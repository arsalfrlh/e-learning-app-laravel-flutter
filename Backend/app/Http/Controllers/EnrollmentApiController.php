<?php

namespace App\Http\Controllers;

use App\Models\Enrollment;
use Illuminate\Http\Request;

class EnrollmentApiController extends Controller
{
    public function studentIndex(Request $request){
        $user = $request->user();
        $data = Enrollment::with(['user','course.user','course.courseSection.courseLesson',
        'course' => function($query){
            $query->withCount(['transaksi' => function($query){
                $query->where('status','settlement');
            },'courseSection']);
        },'course.courseSection' => function($query){
            $query->withCount('courseLesson');
        }])->where('id_user',$user->id)->get();
        return response()->json(['message' => "Menampilkan Khursu yang anda beli", 'success' => true, 'data' => $data]);
    }
}
