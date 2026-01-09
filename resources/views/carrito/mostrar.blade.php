@extends('adminlte::page')

@section('title', 'Carrito de Compras')

@section('content')
<div class="container">

    <h1>Tu Carrito</h1>

    @if(session('success'))
        <div class="alert alert-success">{{ session('success') }}</div>
    @endif

    @if($productos->isEmpty())
        <p>No tienes productos en el carrito.</p>
        <a href="{{ route('dashboard') }}" class="btn btn-primary">Volver al inicio</a>
    @else
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>Producto</th>
                    <th>Precio Unitario (€)</th>
                    <th>Cantidad</th>
                    <th>Subtotal (€)</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                @php
                    $total = 0;
                @endphp
                @foreach($productos as $item)
                    @php
                        $subtotal = $item->cantidad * $item->producto->precio;
                        $total += $subtotal;
                    @endphp
                    <tr>
                        <td>{{ $item->producto->nombre }}</td>
                        <td>{{ number_format($item->producto->precio, 2) }}</td>
                        <td>
                            <form action="{{ route('carrito.actualizar', $item->producto->id) }}" method="POST" style="display:inline-block;">
                                @csrf
                                <input type="number" name="cantidad" value="{{ $item->cantidad }}" min="1" max="{{ $item->producto->stock }}" style="width:70px;" required>
                                <button type="submit" class="btn btn-sm btn-primary">Actualizar</button>
                            </form>
                        </td>
                        <td>{{ number_format($subtotal, 2) }}</td>
                        <td>
                            <form action="{{ route('carrito.eliminar', $item->producto->id) }}" method="POST" onsubmit="return confirm('¿Eliminar este producto del carrito?');" style="display:inline-block;">
                                @csrf
                                @method('DELETE')
                                <button class="btn btn-sm btn-danger">Eliminar</button>
                            </form>
                        </td>
                    </tr>
                @endforeach
                <tr>
                    <td colspan="3" class="text-end"><strong>Total:</strong></td>
                    <td colspan="2"><strong>{{ number_format($total, 2) }} €</strong></td>
                </tr>
            </tbody>
        </table>

        <a href="{{ route('dashboard') }}" class="btn btn-secondary">Seguir comprando</a>
        <!-- Aquí podrías añadir un botón para finalizar compra -->
    @endif

</div>
@endsection
