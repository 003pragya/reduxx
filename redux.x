import React, { useState } from "react";
import { Provider, useDispatch, useSelector } from "react-redux";
import { configureStore, createSlice } from "@reduxjs/toolkit";

// ---------- Redux Slice ----------
const cartSlice = createSlice({
  name: "cart",
  initialState: { items: [], total: 0 },
  reducers: {
    addToCart: (state, action) => {
      const item = action.payload;
      const existing = state.items.find((i) => i.id === item.id);
      if (existing) {
        existing.quantity += 1;
      } else {
        state.items.push({ ...item, quantity: 1 });
      }
      state.total = state.items.reduce(
        (sum, item) => sum + item.price * item.quantity,
        0
      );
    },
    removeFromCart: (state, action) => {
      const id = action.payload;
      state.items = state.items.filter((i) => i.id !== id);
      state.total = state.items.reduce(
        (sum, item) => sum + item.price * item.quantity,
        0
      );
    },
    clearCart: (state) => {
      state.items = [];
      state.total = 0;
    },
  },
});

const { addToCart, removeFromCart, clearCart } = cartSlice.actions;

// ---------- Redux Store ----------
const store = configureStore({
  reducer: { cart: cartSlice.reducer },
});

// ---------- Product List Component ----------
const ProductList = () => {
  const dispatch = useDispatch();
  const products = [
    { id: 1, name: "Laptop", price: 60000 },
    { id: 2, name: "Headphones", price: 2500 },
    { id: 3, name: "Keyboard", price: 1500 },
  ];

  return (
    <div className="p-6 bg-white shadow-md rounded-lg flex-1">
      <h2 className="text-2xl font-semibold mb-4">Products</h2>
      {products.map((product) => (
        <div
          key={product.id}
          className="flex justify-between items-center border-b py-3"
        >
          <div>
            <h3 className="font-medium">{product.name}</h3>
            <p>₹{product.price}</p>
          </div>
          <button
            onClick={() => dispatch(addToCart(product))}
            className="bg-blue-500 text-white px-3 py-1 rounded hover:bg-blue-600"
          >
            Add
