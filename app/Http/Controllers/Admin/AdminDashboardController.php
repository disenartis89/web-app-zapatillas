<?php
namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Producto;
use App\Models\Pedido;
use App\Models\User;

class AdminDashboardController extends Controller
{
    public function index()
    {
        $totalProductos = Producto::count();
        $totalPedidos = Pedido::count();
        $usuariosRegistrados = User::count();
        $ultimosPedidos = Pedido::with('usuario')->orderBy('created_at', 'desc')->limit(5)->get();

        return view('admin.dashboard', compact(
            'totalProductos', 'totalPedidos', 'usuariosRegistrados', 'ultimosPedidos'
        ));
    }
}
?>