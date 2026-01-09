<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Producto extends Model
{
    // Campos que puedes asignar masivamente (crear o actualizar)
    protected $fillable = ['nombre', 'descripcion', 'precio', 'stock'];

    // Relación con carritos (muchos a muchos con tabla pivote carrito_producto)
    public function carritos()
    {
        return $this->belongsToMany(Carrito::class, 'carrito_producto')
                    ->withPivot('cantidad')
                    ->withTimestamps();
    }

    // Relación uno a muchos con detallesPedidos
    public function detallesPedidos()
    {
        return $this->hasMany(DetallePedido::class);
    }

    public function carritoProductos()
{
    return $this->hasMany(CarritoProducto::class);
}

}
