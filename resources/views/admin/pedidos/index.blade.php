@extends('adminlte::page')

@section('title', 'Pedidos')

@section('content_header')
    <h1>Listado de Pedidos</h1>
@stop

@section('content')

@if($pedidos->count() > 0)
    <table class="table table-striped table-bordered">
        <thead>
            <tr>
                <th>ID Pedido</th>
                <th>Cliente</th>
                <th>Correo</th>
                <th>Fecha</th>
                <th>Total</th>
                <th>Estado</th>
                <th>Acciones</th>
            </tr>
        </thead>
        <tbody>
            @foreach($pedidos as $pedido)
                <tr>
                    <td>{{ $pedido->id }}</td>
                    <td>{{ $pedido->usuario->name }}</td>
                    <td>{{ $pedido->usuario->email }}</td>
                    <td>{{ $pedido->created_at->format('d/m/Y H:i') }}</td>
                    <td>{{ number_format($pedido->total, 2) }} €</td>
                    <td>{{ ucfirst($pedido->estado) }}</td>
                    <td>
                        <a href="{{ route('pedido.mostrar', $pedido->id) }}" class="btn btn-sm btn-primary">Ver detalle</a>
                    </td>
                </tr>
            @endforeach
        </tbody>
    </table>
@else
    <p>No hay pedidos para mostrar.</p>
@endif

@stop
