<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\Carrito;
use App\Models\CarritoProducto;
use App\Models\Producto;
use Illuminate\Support\Facades\DB;

class CarritoController extends Controller
{
    public function mostrarCarrito()
    {
    $carrito = Auth::user()->obtenerOCrearCarrito();
    $productos = $carrito->productos;

    return view('carrito.index', compact('productos', 'carrito'));
}


     public function agregarProducto(Request $request)
{
    $request->validate([
        'producto_id' => 'required|exists:productos,id',
        'cantidad' => 'required|integer|min:1',
    ]);

    $carrito = Auth::user()->obtenerOCrearCarrito();

    if ($carrito->productos()->where('producto_id', $request->producto_id)->exists()) {
        $carrito->productos()->updateExistingPivot(
            $request->producto_id,
            ['cantidad' => \DB::raw('cantidad + '.$request->cantidad)]
        );
    } else {
        $carrito->productos()->attach($request->producto_id, [
            'cantidad' => $request->cantidad
        ]);
    }

    return back()->with('success', 'Producto añadido al carrito');
}

    public function actualizarProducto(Request $request, $producto_id)
{
    $request->validate([
        'cantidad' => 'required|integer|min:1'
    ]);

    $carrito = Auth::user()->obtenerOCrearCarrito();

    $carrito->productos()->updateExistingPivot($producto_id, [
        'cantidad' => $request->cantidad
    ]);

    return back()->with('success', 'Cantidad actualizada');
}

public function eliminarProducto($producto_id)
{
    $carrito = Auth::user()->obtenerOCrearCarrito();  // Obtiene el carrito del usuario autenticado

    // Elimina el producto del carrito usando detach en la relación belongsToMany
    $carrito->productos()->detach($producto_id);

    return back()->with('success', 'Producto eliminado del carrito');
}

}
