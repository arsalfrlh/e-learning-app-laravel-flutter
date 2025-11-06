<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Enrollment extends Model
{
    protected $table = "enrollment";
    protected $fillable = ['id_user','course_id','transaction_id','status'];

    //student
    function user(){
        return $this->belongsTo(User::class,'id_user');
    }

    function course(){
        return $this->belongsTo(Course::class,'course_id');
    }
}
