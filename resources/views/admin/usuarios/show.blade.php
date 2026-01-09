@extends('adminlte::page')

@section('title', 'Detalle Usuario')

@section('content_header')
    <h1>Detalle Usuario: {{ $usuario->name }}</h1>
    <a href="{{ route('admin.usuarios.edit', $usuario) }}" class="btn btn-warning mb-3">Editar</a>
    <a href="{{ route('admin.usuarios.index') }}" class="btn btn-secondary mb-3">Volver a la lista</a>
@stop

@section('content')
    <table class="table table-bordered">
        <tr>
            <th>Nombre</th>
            <td>{{ $usuario->name }}</td>
        </tr>
        <tr>
            <th>Email</th>
            <td>{{ $usuario->email }}</td>
        </tr>
        <tr>
            <th>Roles</th>
            <td>{{ $usuario->getRoleNames()->implode(', ') }}</td>
        </tr>
        <tr>
            <th>Creado</th>
            <td>{{ $usuario->created_at->format('d/m/Y H:i') }}</td>
        </tr>
        <tr>
            <th>Actualizado</th>
            <td>{{ $usuario->updated_at->format('d/m/Y H:i') }}</td>
        </tr>
    </table>
@stop
