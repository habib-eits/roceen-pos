<?php

namespace Database\Seeders;

// use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use App\Models\Product;
use Illuminate\Database\Seeder;
use App\Models\ProductVariation;
use Database\Seeders\Accounting\ChartOfAccountSeeder;
use Database\Seeders\Accounting\VoucherTypeSeeder;
use Database\Seeders\Startup\CompanySeeder;
use Database\Seeders\Startups\TaxSeeder;
use Database\Seeders\Startups\UnitSeeder;
use Database\Seeders\Startups\UserSeeder;
use Database\Seeders\Startups\BrandSeeder;
use Database\Seeders\Startups\PartySeeder;
use Database\Seeders\Startups\CategorySeeder;
use Database\Seeders\Startups\WarehouseSeeder;

class DatabaseSeeder extends Seeder
{
    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        // \App\Models\User::factory(10)->create();

        // \App\Models\User::factory()->create([
        //     'name' => 'Test User',
        //     'email' => 'test@example.com',
        // ]);
        $this->call([
            BrandSeeder::class,
            CategorySeeder::class,
            PartySeeder::class,
            TaxSeeder::class,
            UnitSeeder::class,
            UserSeeder::class,
            WarehouseSeeder::class,
            RolesAndPermissionsSeeder::class,
            CompanySeeder::class,
            ChartOfAccountSeeder::class,
            VoucherTypeSeeder::class,

        ]);

        $product = Product::create([
            'name' => 'Topside',      
            'product_type' => 'Topside',     
            'variation_type' => 'item',      
            'variation_type' => 'single',      
        ]);

        ProductVariation::create([
            'product_id' =>  $product->id,
            'name' =>  $product->namespace,
            'product_type' =>  $product->product_type,
            'barcode' =>  $product->product_type,
        ]);

        
    }
}
