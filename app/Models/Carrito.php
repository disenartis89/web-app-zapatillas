<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Carrito extends Model
{
    protected $fillable = ['user_id'];  // si necesitas asignar otros campos, agrégalos

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function productos()
    {
        return $this->belongsToMany(Producto::class)
                    ->withPivot('cantidad')
                    ->withTimestamps();
    }

    public function total()
    {
        return $this->productos->sum(function ($producto) {
            return $producto->precio * $producto->pivot->cantidad;
        });
    }
}
