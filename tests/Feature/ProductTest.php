<?php

namespace Tests\Feature;

use App\Models\Product;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class ProductTest extends TestCase
{
    use RefreshDatabase;

    /** @test */
    public function index_page_is_accessible()
    {
        $response = $this->get('/products');
        
        $response->assertStatus(200);
        $response->assertViewIs('products.index');
    }

    /** @test */
    public function guest_cannot_access_create_form()
    {
        $response = $this->get('/products/create');
        
        $response->assertRedirect('/login');
    }

    /** @test */
    public function authenticated_user_can_access_create_form()
    {
        $user = User::factory()->create();
        
        $response = $this->actingAs($user)->get('/products/create');
        
        $response->assertStatus(200);
        $response->assertViewIs('products.create');
    }

    /** @test */
    public function authenticated_user_can_create_product()
    {
        $user = User::factory()->create();
        
        $productData = [
            'name' => 'Test Product',
            'price' => 100000,
            'stock' => 10,
            'description' => 'Test description',
        ];
        
        $response = $this->actingAs($user)->post('/products', $productData);
        
        $response->assertRedirect(route('products.index'));
        $response->assertSessionHas('success', 'Barang berhasil dibuat!');
        
        $this->assertDatabaseHas('products', [
            'name' => 'Test Product',
            'price' => 100000,
            'stock' => 10,
            'user_id' => $user->id,
        ]);
    }

    /** @test */
    public function product_creation_requires_authentication()
    {
        $productData = [
            'name' => 'Test Product',
            'price' => 100000,
            'stock' => 10,
            'description' => 'Test description',
        ];
        
        $response = $this->post('/products', $productData);
        
        $response->assertRedirect('/login');
    }

    /** @test */
    public function product_creation_validates_required_fields()
    {
        $user = User::factory()->create();
        
        $response = $this->actingAs($user)->post('/products', []);
        
        $response->assertSessionHasErrors(['name', 'price', 'stock', 'description']);
    }

    /** @test */
    public function user_can_view_product_detail()
    {
        $user = User::factory()->create();
        $product = Product::factory()->create(['user_id' => $user->id]);
        
        $response = $this->get("/products/{$product->id}");
        
        $response->assertStatus(200);
        $response->assertViewIs('products.show');
        $response->assertViewHas('product', $product);
    }

    /** @test */
    public function owner_can_update_their_product()
    {
        $user = User::factory()->create();
        $product = Product::factory()->create(['user_id' => $user->id]);
        
        $updatedData = [
            'name' => 'Updated Product',
            'price' => 200000,
            'stock' => 20,
            'description' => 'Updated description',
        ];
        
        $response = $this->actingAs($user)->put("/products/{$product->id}", $updatedData);
        
        $response->assertRedirect(route('products.index'));
        $response->assertSessionHas('success', 'Barang berhasil diupdate!');
        
        $this->assertDatabaseHas('products', [
            'id' => $product->id,
            'name' => 'Updated Product',
            'price' => 200000,
        ]);
    }

    /** @test */
    public function non_owner_cannot_update_product()
    {
        $owner = User::factory()->create();
        $otherUser = User::factory()->create();
        $product = Product::factory()->create(['user_id' => $owner->id]);
        
        $updatedData = [
            'name' => 'Updated Product',
            'price' => 200000,
            'stock' => 20,
            'description' => 'Updated description',
        ];
        
        $response = $this->actingAs($otherUser)->put("/products/{$product->id}", $updatedData);
        
        $response->assertRedirect(route('products.index'));
        $response->assertSessionHas('error', 'Anda tidak berhak mengedit data ini!');
        
        // Product should not be updated
        $this->assertDatabaseMissing('products', [
            'id' => $product->id,
            'name' => 'Updated Product',
        ]);
    }

    /** @test */
    public function owner_can_delete_their_product()
    {
        $user = User::factory()->create();
        $product = Product::factory()->create(['user_id' => $user->id]);
        
        $response = $this->actingAs($user)->delete("/products/{$product->id}");
        
        $response->assertRedirect(route('products.index'));
        $response->assertSessionHas('success', 'Barang berhasil dihapus!');
        
        $this->assertDatabaseMissing('products', ['id' => $product->id]);
    }

    /** @test */
    public function non_owner_cannot_delete_product()
    {
        $owner = User::factory()->create();
        $otherUser = User::factory()->create();
        $product = Product::factory()->create(['user_id' => $owner->id]);
        
        $response = $this->actingAs($otherUser)->delete("/products/{$product->id}");
        
        $response->assertStatus(403);
        
        // Product should still exist
        $this->assertDatabaseHas('products', ['id' => $product->id]);
    }

    /** @test */
    public function search_functionality_works()
    {
        $user = User::factory()->create();
        Product::factory()->create(['name' => 'Laptop Asus', 'user_id' => $user->id]);
        Product::factory()->create(['name' => 'Mouse Logitech', 'user_id' => $user->id]);
        Product::factory()->create(['name' => 'Keyboard Mechanical', 'user_id' => $user->id]);
        
        $response = $this->get('/products?search=Laptop');
        
        $response->assertStatus(200);
        $response->assertSee('Laptop Asus');
        $response->assertDontSee('Mouse Logitech');
        $response->assertDontSee('Keyboard Mechanical');
    }
}
