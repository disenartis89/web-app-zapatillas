@extends('adminlte::page')

@section('title', 'Detalle del Pedido')

@section('content_header')
    <h1>Detalle del Pedido #{{ $pedido->id }}</h1>
@stop

@section('content')

@if(session('success'))
    <div class="alert alert-success">{{ session('success') }}</div>
@endif

<h3>Datos del Cliente</h3>
<ul>
    <li><strong>Nombre:</strong> {{ $pedido->usuario->name }}</li>
    <li><strong>Email:</strong> {{ $pedido->usuario->email }}</li>
    <li><strong>Teléfono:</strong> {{ $pedido->usuario->telefono ?? 'No disponible' }}</li>
    <!-- Añade más campos si tienes -->
</ul>

<p><strong>Estado:</strong> {{ ucfirst($pedido->estado) }}</p>
<p><strong>Fecha:</strong> {{ $pedido->created_at->format('d/m/Y H:i') }}</p>

<table class="table table-striped">
    <thead>
        <tr>
            <th>Producto</th>
            <th>Cantidad</th>
            <th>Precio Unitario</th>
            <th>Subtotal</th>
        </tr>
    </thead>
    <tbody>
        @foreach($pedido->productos as $producto)
            <tr>
                <td>{{ $producto->nombre }}</td>
                <td>{{ $producto->pivot->cantidad }}</td>
                <td>{{ number_format($producto->pivot->precio_unitario, 2) }} €</td>
                <td>{{ number_format($producto->pivot->precio_unitario * $producto->pivot->cantidad, 2) }} €</td>
            </tr>
        @endforeach
    </tbody>
</table>

<h3>Total: {{ number_format($pedido->total, 2) }} €</h3>

<a href="{{ route('pedido.historialCliente') }}" class="btn btn-primary">Volver a Mis Pedidos</a>

@stop
   