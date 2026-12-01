<?php

// BAGIAN 3: PRAKTIK LARAVEL (MINI CRUD TASK)

namespace App\Http\Controllers;

use App\Models\Task;
use App\Models\Category;
use Illuminate\Http\Request;

class TaskController extends Controller
{
    public function index()
    {
        $tasks = Task::with('category')->get();
        return view('tasks.index', compact('tasks'));
    }

    public function store(Request $request)
    {
        $request->validate([
            'title' => 'required|min:5',
            'description' => 'required',
            'status' => 'required',
            'category_id' => 'required'
        ]);

        Task::create($request->all());

        return redirect()->route('tasks.index')
                         ->with('success', 'Tugas berhasil ditambahkan.');
    }

    // bagian bonus tidak sempat dikerjakan karena waktu sudah hampir habis
}