<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Pedido;
use Illuminate\Http\Request;

class AdminPedidoController extends Controller
{
    public function show($id)
    {
        $pedido = Pedido::with('usuario', 'productos')->findOrFail($id);

        return view('admin.pedidos.show', compact('pedido'));
    }

    public function index()
{
    $pedidos = Pedido::with('usuario')->orderBy('created_at', 'desc')->paginate(10);
    return view('admin.pedidos.index', compact('pedidos'));
}
}
