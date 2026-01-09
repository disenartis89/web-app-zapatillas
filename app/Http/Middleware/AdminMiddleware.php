<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\User;  // Importa el modelo User para la anotación

class AdminMiddleware
{
    public function handle(Request $request, Closure $next)
    {
        /** @var User|null $user */
        $user = Auth::user();

        if ($user && $user->hasRole('admin')) {
            return $next($request);
        }

        abort(403, 'Acceso no autorizado');
    }
}
