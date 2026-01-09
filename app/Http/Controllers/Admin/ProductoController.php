<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Producto;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class ProductoController extends Controller
{
    /**
     * Mostrar la lista de productos.
     */
    public function index(Request $request)
{
    // Obtener el término de búsqueda enviado desde el formulario (input 'search')
    $search = $request->input('search');

    // Construir la consulta base
    $query = Producto::query();

    // Si hay término de búsqueda, agregar filtro
    if ($search) {
        $query->where('nombre', 'LIKE', '%' . $search . '%');
    }

    // Obtener los productos ordenados y paginados
    $productos = $query->orderBy('created_at', 'desc')->paginate(10);

    // Mantener el parámetro search en los enlaces de paginación
    $productos->appends(['search' => $search]);

    // Devolver la vista con los productos y el término de búsqueda
    return view('admin.productos.index', compact('productos', 'search'));
}

    // Método para el listado público visible por usuarios normales
    public function listadoPublico()
    {
        $productos = Producto::paginate(10);
        return view('productos.index', compact('productos'));
    }

    /**
     * Mostrar formulario para crear nuevo producto.
     */
    public function create()
    {
        return view('admin.productos.create');
    }

    /**
     * Almacenar nuevo producto.
     */
    public function store(Request $request)
    {
        // Validar campos
        $request->validate([
            'nombre' => 'required|string|max:255',
            'descripcion' => 'nullable|string',
            'precio' => 'required|numeric|min:0',
            'stock' => 'required|integer|min:0',
            'imagen' => 'nullable|image|max:2048', // máximo 2MB
        ]);

        $producto = new Producto();
        $producto->nombre = $request->nombre;
        $producto->descripcion = $request->descripcion;
        $producto->precio = $request->precio;
        $producto->stock = $request->stock;

        // Manejo de la imagen
        if ($request->hasFile('imagen')) {
    $file = $request->file('imagen');
    $nombreArchivo = time() . '_' . preg_replace('/\s+/', '_', $file->getClientOriginalName());

    // Ruta absoluta para guardar
    $ruta = storage_path('app/public/productos');

    // Crear carpeta si no existe
    if (!file_exists($ruta)) {
        mkdir($ruta, 0775, true);
    }

    // Mover el archivo manualmente
    $file->move($ruta, $nombreArchivo);

    // Debug para confirmar
    info("Archivo guardado en: " . $ruta . '/' . $nombreArchivo);

    $producto->imagen = $nombreArchivo;
}


        $producto->save();

        return redirect()->route('admin.productos.index')->with('success', 'Producto creado correctamente.');
    }

    /**
     * Mostrar formulario para editar producto.
     */
    public function edit(Producto $producto)
    {
        return view('admin.productos.edit', compact('producto'));
    }

    /**
     * Actualizar producto.
     */
    public function update(Request $request, Producto $producto)
    {
        $request->validate([
            'nombre' => 'required|string|max:255',
            'descripcion' => 'nullable|string',
            'precio' => 'required|numeric|min:0',
            'stock' => 'required|integer|min:0',
            'imagen' => 'nullable|image|max:2048',
        ]);

        $producto->nombre = $request->nombre;
        $producto->descripcion = $request->descripcion;
        $producto->precio = $request->precio;
        $producto->stock = $request->stock;

        if ($request->hasFile('imagen')) {
            // Eliminar imagen antigua si existe
            if ($producto->imagen && Storage::exists('public/productos/' . $producto->imagen)) {
                Storage::delete('public/productos/' . $producto->imagen);
            }
            $file = $request->file('imagen');
            $nombreArchivo = time() . '_' . preg_replace('/\s+/', '_', $file->getClientOriginalName());
            $file->storeAs('public/productos', $nombreArchivo);
            $producto->imagen = $nombreArchivo;
        }

        $producto->save();

        return redirect()->route('admin.productos.index')->with('success', 'Producto actualizado correctamente.');
    }

    /**
     * Eliminar producto.
     */
    public function destroy(Producto $producto)
    {
        if ($producto->imagen && Storage::exists('public/productos/' . $producto->imagen)) {
            Storage::delete('public/productos/' . $producto->imagen);
        }

        $producto->delete();

        return redirect()->route('admin.productos.index')->with('success', 'Producto eliminado correctamente.');
    }
}
