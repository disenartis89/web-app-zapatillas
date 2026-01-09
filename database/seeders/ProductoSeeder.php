<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Producto;
use Illuminate\Support\Str;

class ProductoSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
         // Puedes usar Faker para generar datos aleatorios
        $faker = \Faker\Factory::create();

        // Si tienes una carpeta pública con imágenes de ejemplo (public/storage/productos),
        // puedes usar imágenes repetidas o generar nombres ficticios de imagen.
        // Aquí usaremos imágenes genéricas tipo "zapatilla1.jpg", "zapatilla2.jpg" etc.

        for ($i = 1; $i <= 30; $i++) {
            Producto::create([
                'nombre' => 'Zapatilla Modelo ' . $faker->unique()->word,
                'descripcion' => $faker->sentence(10),
                'precio' => $faker->randomFloat(2, 50, 150), // precio entre 50 y 150
                'stock' => $faker->numberBetween(10, 100),
                'imagen' => 'zapatilla' . ($i % 10 + 1) . '.jpg', // cicla entre 10 imágenes
            ]);
        }
    }
}
