<?php

namespace App\Providers;

use App\Models\User;
use Illuminate\Support;

class UserController extends Controller
{
    public function index()
    {
        $users = User::all();
        return view('usuarios.index', compact('users'));
    }
}

?>