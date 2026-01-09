<?php

use Illuminate\Support\Facades\Route;
use Illuminate\Support\Facades\Auth;
use App\Http\Controllers\UserDashboardController;
use App\Http\Controllers\Admin\AdminDashboardController;
use App\Http\Controllers\Admin\ProductoController as AdminProductoController;
use App\Http\Controllers\Admin\UsuarioController;
use App\Http\Controllers\Admin\AdminPedidoController;
use App\Http\Controllers\TiendaController;
use App\Http\Controllers\ProductoController;
use App\Http\Controllers\CarritoController;
use App\Http\Controllers\PedidoController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\Auth\AuthenticatedSessionController;
use App\Http\Middleware\AdminMiddleware;
use App\Http\Controllers\Admin\AdminProfileController;
use App\Http\Controllers\UserController;
/*
|--------------------------------------------------------------------------
| Rutas públicas
|--------------------------------------------------------------------------
*/

Route::get('/', function () {
    if (Auth::check()) {
        return redirect()->route('user.dashboard');
    }

    return view('welcome');
})->name('bienvenida');

require __DIR__.'/auth.php';

Route::get('/producto/{id}', [ProductoController::class, 'detalle'])->name('producto.detalle');

/*
|--------------------------------------------------------------------------
| Rutas protegidas por autenticación (usuarios normales)
|--------------------------------------------------------------------------
*/

Route::middleware(['auth'])->get('/user.dashboard', function () {
    return redirect()->route('productos.listado');
})->name('user.dashboard');

Route::get('/productos', [ProductController::class, 'index'])->name('user.productos');

Route::middleware('auth')->group(function () {

    Route::get('/admin/usuarios', [UserController::class, 'index'])
        ->name('admin.usuarios.index');

    // Perfil usuario normal
    Route::get('/profile/edit', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');

    // Dashboard usuario normal
    Route::get('/dashboard', [UserDashboardController::class, 'index'])->name('user.dashboard');

    
    // Rutas carrito
    Route::get('/carrito', [CarritoController::class, 'mostrarCarrito'])->name('carrito.mostrar');
    Route::post('/carrito/agregar', [CarritoController::class, 'agregarProducto'])->name('carrito.agregar');
    Route::post('/carrito/actualizar/{producto_id}', [CarritoController::class, 'actualizarProducto'])->name('carrito.actualizar');
    Route::delete('/carrito/eliminar/{producto_id}', [CarritoController::class, 'eliminarProducto'])->name('carrito.eliminar');

    // Checkout y pedidos usuario
    Route::post('/checkout', [PedidoController::class, 'checkout'])->name('pedido.checkout');
    Route::get('/pedido/{id}', [PedidoController::class, 'mostrar'])->name('pedido.mostrar');

    // Historial de pedidos cliente
    Route::get('/mis-pedidos', [PedidoController::class, 'historialCliente'])->name('pedido.historialCliente');

    // Listado público productos
    Route::get('/productos', [ProductoController::class, 'listadoPublico'])->name('productos.listado');
});

/*
|--------------------------------------------------------------------------
| Rutas administración (solo admin)
|--------------------------------------------------------------------------
*/
Route::middleware(['auth', AdminMiddleware::class])
    ->prefix('admin')
    ->name('admin.')
    ->group(function () {

        // Dashboard admin
        Route::get('/', [AdminDashboardController::class, 'index'])->name('dashboard');

        // Redirigir GET /admin/profile a /admin/profile/edit para admin
        Route::get('/profile', function () {
            return redirect()->route('admin.profile.edit');
        })->name('profile.show');

        // Perfil admin
        Route::get('/profile/edit', [AdminProfileController::class, 'edit'])->name('profile.edit');
        Route::patch('/profile', [AdminProfileController::class, 'update'])->name('profile.update');
        Route::delete('/profile', [AdminProfileController::class, 'destroy'])->name('profile.destroy');

        // Gestión productos admin
        Route::resource('productos', AdminProductoController::class);

        // Gestión usuarios admin
        Route::resource('usuarios', UsuarioController::class);

    

        // Gestión pedidos admin
        Route::get('/pedidos', [AdminPedidoController::class, 'index'])->name('pedidos.index');
        Route::get('/pedidos/{pedido}', [AdminPedidoController::class, 'show'])->name('pedidos.show');
    });

// Ruta para logout (general)
Route::post('/logout', [AuthenticatedSessionController::class, 'destroy'])->name('logout');

// Redirigir /home a dashboard correspondiente
Route::get('/home', function () {
    $user = Auth::user();
    if ($user && $user->hasRole('admin')) {
        return redirect()->route('admin.dashboard');
    }
    return redirect()->route('user.dashboard');
})->name('home');
