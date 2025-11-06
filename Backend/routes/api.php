<?php

use App\Http\Controllers\AuthApiController;
use App\Http\Controllers\CourseApiController;
use App\Http\Controllers\EnrollmentApiController;
use App\Http\Controllers\MessageApiController;
use App\Http\Controllers\PaymentApiController;
use App\Http\Controllers\UserApiController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');

Route::post('/login',[AuthApiController::class,'login']);
Route::post('/register',[AuthApiController::class,'register']);

Route::middleware(['auth:sanctum','student'])->prefix('student')->group(function(){
    Route::get('/course',[CourseApiController::class,'studentIndex']);
    Route::get('/payment',[PaymentApiController::class,'studentIndex']);
    Route::post('/payment/course/order',[PaymentApiController::class,'studentOrderCourse']);
    Route::get('/payment/status',[PaymentApiController::class,'cekStatus']);
    Route::get('/course/enrollment',[EnrollmentApiController::class,'studentIndex']);
});

Route::middleware(['auth:sanctum','instructor'])->prefix('instruktor')->group(function(){
    Route::get('/course',[CourseApiController::class,'instruktorIndex']);
    Route::post('/course/tambah',[CourseApiController::class,'instruktorCreate']);
    Route::post('/course/section/tambah',[CourseApiController::class,'instruktorCreateSection']);
    Route::post('/course/lesson/tambah',[CourseApiController::class,'instruktorCreateLesson']);
    Route::post('/course/update',[CourseApiController::class,'instruktorCourseUpdate']);
    Route::post('/course/section/lesson/update',[CourseApiController::class,'instruktorSectionLessonUpdate']);
    Route::delete('/course/section/lesson/destroy/{id}',[CourseApiController::class,'instruktorDestroySectionLesson']);
    Route::delete('/course/destroy/{id}',[CourseApiController::class,'instruktorDestroyCourse']);
});

Route::middleware(['auth:sanctum','admin'])->prefix('admin')->group(function(){
    Route::get('/course',[CourseApiController::class,'adminIndex']);
    Route::put('/course/confirm',[CourseApiController::class,'adminConfirm']);
    Route::get('/user',[UserApiController::class,'adminIndex']);
    Route::get('/payment',[PaymentApiController::class,'adminIndex']);
});

Route::middleware('auth:sanctum')->group(function(){
    Route::get('/chat/user',[MessageApiController::class,'index']);
    Route::get('/chat/room',[MessageApiController::class,'chatRoom']);
    Route::post('/chat/message',[MessageApiController::class,'chatMessage']);
    Route::post('/profile',[UserApiController::class,'update']);
    Route::post('/logout',[AuthApiController::class,'logout']);
});