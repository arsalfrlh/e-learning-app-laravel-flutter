<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('enrollment', function (Blueprint $table) {
            $table->integer('id')->primary()->autoIncrement();
            $table->integer('id_user');
            $table->integer('course_id');
            $table->integer('transaction_id');
            $table->enum('status',['active','completed'])->default('active');
            $table->timestamps();

            $table->foreign('id_user')->on('users')->references('id')->onDelete('cascade');
            $table->foreign('course_id')->on('course')->references('id')->onDelete('cascade');
            $table->foreign('transaction_id')->on('transaction')->references('id')->onDelete('cascade');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('enrollment');
    }
};
