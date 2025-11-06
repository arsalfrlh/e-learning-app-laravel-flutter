<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Transaction extends Model
{
    protected $table = "transaction";
    protected $fillable = ['id_user','course_id','order_id','total','payment_type','payment_chanel','payment_code','status','expire'];

    //student
    function user(){
        return $this->belongsTo(User::class,'id_user');
    }

    function course(){
        return $this->belongsTo(Course::class,'course_id');
    }
}
