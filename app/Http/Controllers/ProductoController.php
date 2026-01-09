<?php

namespace App\Http\Controllers;

use App\Models\Producto;

class ProductoController extends Controller
{
    public function index()
    {
        $productos = Producto::where('stock', '>', 0)->paginate(9);

        return view('productos.index', compact('productos'));
    }

    public function listadoPublico()
{
    $productos = Producto::paginate(9);
    return view('productos.index', compact('productos'));
}

public function detalle($id)
{
    $producto = Producto::findOrFail($id);
    return view('producto.detalle', compact('producto'));
}

}
