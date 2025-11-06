<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Course extends Model
{
    protected $table = "course";
    protected $fillable = ['id_user','title','description','thumbnail','price','status'];

    // pembuat
    function user(){
        return $this->belongsTo(User::class,'id_user');
    }

    function courseSection(){
        return $this->hasMany(CourseSection::class,'course_id');
    }

    function transaksi(){
        return $this->hasMany(Transaction::class,'course_id');
    }

    function enrollment(){
        return $this->hasMany(Enrollment::class,'course_id');
    }
}
