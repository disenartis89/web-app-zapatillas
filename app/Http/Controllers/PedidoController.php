<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\Pedido;

class PedidoController extends Controller
{
    // Método para confirmar la compra (checkout)
    public function checkout()
    {
        $user = Auth::user();
    // Obtener carrito del usuario
    $carrito = $user->obtenerOCrearCarrito();

    if ($carrito->productos->isEmpty()) {
        return redirect()->route('carrito.mostrar')->with('error', 'Tu carrito está vacío.');
    }

    // Calcular total
    $total = $carrito->total();

    // Crear nuevo pedido
    $pedido = Pedido::create([
        'user_id' => $user->id,
        'total' => $total,
        'estado' => 'pendiente',
    ]);

    // Asociar productos al pedido con cantidad y precio actual
    foreach ($carrito->productos as $producto) {
        $pedido->productos()->attach($producto->id, [
            'cantidad' => $producto->pivot->cantidad,
            'precio_unitario' => $producto->precio,
        ]);
    }

    // Vaciar carrito
    $carrito->productos()->detach();

    return redirect()->route('pedido.mostrar', $pedido->id)
                     ->with('success', 'Compra confirmada correctamente.');

        
    }

    //Mostrar pedido
    public function mostrar($id)
{
    $pedido = Pedido::with('productos')->findOrFail($id);

    $user = Auth::user();

    if ($pedido->user_id !== $user->id && !$user->hasRole('admin')) {
        abort(403);
    }

    return view('pedido.show', compact('pedido'));
}
    // Método para que admin vea todos los pedidos
    public function index()
    {
        $pedidos = Pedido::with('usuario')->get();

        return view('admin.pedidos.index', compact('pedidos'));
    }

    //Historial de compra del cliente
    public function historialCliente()
{
    $user = auth()->user();
    $pedidos = $user->pedidos()->with('productos')->orderBy('created_at', 'desc')->get();

    return view('pedido.historial_cliente', compact('pedidos'));
}

//Historial de ventas
public function historialAdmin()
{
    $pedidos = Pedido::with('usuario', 'productos')->orderBy('created_at', 'desc')->get();

    return view('admin.pedidos.historial', compact('pedidos'));
}

public function historialUsuario()
{
    $pedidos = auth()->user()->pedidos()->with('productos')->get();
    return view('admin.pedidos.historial', compact('pedidos'));
}
}
