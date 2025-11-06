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
        Schema::create('course_lesson', function (Blueprint $table) {
            $table->integer('id')->primary()->autoIncrement();
            $table->integer('course_section_id');
            $table->string('title');
            $table->enum('content_type',['video','pdf','text']);
            $table->text('content');
            $table->timestamps();

            $table->foreign('course_section_id')->on('course_section')->references('id')->onDelete('cascade');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('course_lesson');
    }
};
