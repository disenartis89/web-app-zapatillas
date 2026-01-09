<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Producto;

class TiendaController extends Controller
{
    public function index()
    {
        $productos = Producto::all();
        return view('tienda', compact('productos'));
    }
}

?>