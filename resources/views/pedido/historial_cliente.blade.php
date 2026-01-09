@extends('adminlte::page')

@section('title', 'Mis Pedidos')

@section('content_header')
    <h1>Historial de Pedidos</h1>
@stop

@section('content')
    @if($pedidos->isEmpty())
        <p>No has realizado ningún pedido todavía.</p>
    @else
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>ID Pedido</th>
                    <th>Fecha</th>
                    <th>Total</th>
                    <th>Estado</th>
                    <th>Detalles</th>
                </tr>
            </thead>
            <tbody>
                @foreach($pedidos as $pedido)
                    <tr>
                        <td>{{ $pedido->id }}</td>
                        <td>{{ $pedido->created_at->format('d/m/Y H:i') }}</td>
                        <td>{{ number_format($pedido->total, 2) }} €</td>
                        <td>{{ ucfirst($pedido->estado) }}</td>
                        <td>
                            <a href="{{ route('pedido.mostrar', $pedido->id) }}" class="btn btn-primary btn-sm">Ver detalles</a>
                        </td>
                    </tr>
                @endforeach
            </tbody>
        </table>
    @endif
@stop
