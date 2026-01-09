@extends('adminlte::page')

@section('title', 'Usuarios')

@section('content_header')
    <h1>Gestión de Usuarios</h1>
    <a href="{{ route('admin.usuarios.create') }}" class="btn btn-success mb-3">Crear Usuario</a>
@stop

@section('content')
    @if(session('success'))
        <div class="alert alert-success">{{ session('success') }}</div>
    @endif

    @if($usuarios->count())
        <table class="table table-bordered table-striped">
            <thead>
                <tr>
                    <th>Nombre</th>
                    <th>Email</th>
                    <th>Roles</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                @foreach($usuarios as $usuario)
                    <tr>
                        <td>{{ $usuario->name }}</td>
                        <td>{{ $usuario->email }}</td>
                        <td>{{ $usuario->getRoleNames()->implode(', ') }}</td>
                        <td>
                            <a href="{{ route('admin.usuarios.show', $usuario) }}" class="btn btn-info btn-sm">Ver</a>
                            <a href="{{ route('admin.usuarios.edit', $usuario) }}" class="btn btn-warning btn-sm">Editar</a>
                            <form action="{{ route('admin.usuarios.destroy', $usuario) }}" method="POST" style="display:inline-block;">
                                @csrf
                                @method('DELETE')
                                <button class="btn btn-danger btn-sm" onclick="return confirm('¿Seguro quieres eliminar este usuario?')">Eliminar</button>
                            </form>
                        </td>
                    </tr>
                @endforeach
            </tbody>
        </table>
    @else
        <p>No hay usuarios registrados.</p>
    @endif
@stop
