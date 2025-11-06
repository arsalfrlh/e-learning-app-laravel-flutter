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
        Schema::create('transaction', function (Blueprint $table) {
            $table->integer('id')->primary()->autoIncrement();
            $table->integer('id_user');
            $table->integer('course_id');
            $table->string('order_id');
            $table->integer('total');
            $table->string('payment_type');
            $table->string('payment_chanel');
            $table->string('payment_code');
            $table->enum('status',['pending','settlement','cancel','expire'])->default('pending');
            $table->dateTime('expire');
            $table->timestamps();

            $table->foreign('id_user')->on('users')->references('id')->onDelete('cascade');
            $table->foreign('course_id')->on('course')->references('id')->onDelete('cascade');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('transaction');
    }
};
