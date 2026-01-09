<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Spatie\Permission\Traits\HasRoles;
use App\Models\Carrito; // ¡Importante!

class User extends Authenticatable
{
    use HasFactory, Notifiable, HasRoles;

    protected $fillable = [
        'name',
        'email',
        'password',
        'role',   
        // No es necesario tener 'role' aquí si usas Spatie
    ];

    protected $hidden = [
        'password',
        'remember_token',
    ];

    protected $casts = [
        'email_verified_at' => 'datetime',
        'password' => 'hashed',
    ];

    public function carrito()
    {
        return $this->hasOne(Carrito::class);
    }

    public function obtenerOCrearCarrito()
    {
       $carrito = $this->carrito()->first();

    if (!$carrito) {
        $carrito = $this->carrito()->create();
    }

    return $carrito;
    }

    public function pedidos()
{
    return $this->hasMany(Pedido::class);
}

}