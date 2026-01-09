@extends('adminlte::page')

@section('title', 'Detalle del producto')

@section('content_header')
    <h1>{{ $producto->nombre }}</h1>
@stop

@section('content')
    <p>Precio: {{ $producto->precio }} €</p>
    <img src="{{ asset('storage/' . $producto->imagen) }}" alt="{{ $producto->nombre }}" width="300">
    <p>Descripción: {{ $producto->descripcion ?? 'Sin descripción' }}</p>
    <a href="{{ url()->previous() }}">Volver</a>
@stop
