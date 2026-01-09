@extends('adminlte::page')

@section('title', 'Dashboard Admin')

@section('content_header')
    <h1>Panel de Administración</h1>
@stop

@section('content')
<div class="row">
    <div class="col-lg-3 col-6">
        <div class="small-box bg-info">
            <div class="inner">
                <h3>{{ $totalProductos }}</h3>
                <p>Productos</p>
            </div>
            <div class="icon">
                <i class="fas fa-shoe-prints"></i>
            </div>
            <a href="{{ route('admin.productos.index') }}" class="small-box-footer">
                Ver productos <i class="fas fa-arrow-circle-right"></i>
            </a>
        </div>
    </div>

    <div class="col-lg-3 col-6">
        <div class="small-box bg-success">
            <div class="inner">
                <h3>{{ $totalPedidos }}</h3>
                <p>Pedidos</p>
            </div>
            <div class="icon">
                <i class="fas fa-shopping-cart"></i>
            </div>
            <a href="{{ route('admin.pedidos.index') }}" class="small-box-footer">
                Ver pedidos <i class="fas fa-arrow-circle-right"></i>
            </a>
        </div>
    </div>

    <div class="col-lg-3 col-6">
        <div class="small-box bg-warning">
            <div class="inner">
                <h3>{{ $usuariosRegistrados }}</h3>
                <p>Usuarios registrados</p>
            </div>
            <div class="icon">
                <i class="fas fa-users"></i>
            </div>
            <a href="{{ route('admin.usuarios.index') }}" class="small-box-footer">
                Ver usuarios <i class="fas fa-arrow-circle-right"></i>
            </a>
        </div>
    </div>
</div>

<h3>Últimos pedidos</h3>
<table class="table table-striped">
    <thead>
        <tr>
            <th>ID Pedido</th>
            <th>Cliente</th>
            <th>Estado</th>
            <th>Fecha</th>
            <th>Total</th>
            <th>Ver</th>
        </tr>
    </thead>
    <tbody>
        @foreach($ultimosPedidos as $pedido)
            <tr>
                <td>{{ $pedido->id }}</td>
                <td>{{ $pedido->usuario->name }}</td>
                <td>{{ ucfirst($pedido->estado) }}</td>
                <td>{{ $pedido->created_at->format('d/m/Y H:i') }}</td>
                <td>{{ number_format($pedido->total, 2) }} €</td>
                <td>
                    <a href="{{ route('admin.pedidos.show', $pedido->id) }}" class="btn btn-sm btn-primary">Ver pedido</a>
                </td>
            </tr>
        @endforeach
    </tbody>
</table>
@stop
