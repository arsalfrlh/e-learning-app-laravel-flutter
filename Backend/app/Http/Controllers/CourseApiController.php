<?php

namespace App\Http\Controllers;

use App\Models\Course;
use App\Models\CourseLesson;
use App\Models\CourseSection;
use Exception;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class CourseApiController extends Controller
{
    public function instruktorIndex(Request $request){
        $user = $request->user();
        $data = Course::with(['courseSection.courseLesson','user','enrollment.user','enrollment.course.user','enrollment.course.courseSection.courseLesson','enrollment.course' => function($query){
            $query->withCount(['transaksi' => function($query){
                $query->where('status','settlement');
            },'courseSection']);
        },'enrollment.course.courseSection' => function($query){
            $query->withCount('courseLesson');
        }])->withCount(['transaksi' => function($query){
            $query->where('status','settlement');
        },'courseSection'])->where('id_user', $user->id)->get();

        return response()->json(['message' => "Menampilkan Semua Khursus Anda", 'success' => true, 'data' => $data]);
    }

    public function instruktorCreate(Request $request){
        $user = $request->user();
        $validator = Validator::make($request->all(),[
            'title' => 'required',
            'description' => 'required',
            'thumbnail' => 'required|image|mimes:jpeg,jpeg,png',
            'price' => 'required|numeric'
        ]);

        if($validator->fails()){
            return response()->json(['message' => $validator->errors()->all(), 'success' => false]);
        }

        if($request->hasFile('thumbnail')){
            $thumbnail = $request->file('thumbnail');
            $nmthumbnail = time() . '_' . $thumbnail->getClientOriginalName();
            $thumbnail->move(public_path('images'), $nmthumbnail);
        }else{
            $nmthumbnail = null;
        }

        $data = Course::create([
            'id_user' => $user->id,
            'title' => $request->title,
            'description' => $request->description,
            'thumbnail' => $nmthumbnail,
            'price' => $request->price
        ]);

        return response()->json(['message' => "Berhasil menambahkan khursus", 'success' => true, 'data' => $data]);
    }

    public function instruktorCreateSection(Request $request){
        $validator = Validator::make($request->all(),[
            'id_course' => 'required|numeric',
            'section' => 'required|array'
        ]);

        if($validator->fails()){
            return response()->json(['message' => $validator->errors()->all(), 'success' => false]);
        }

        $data = [];
        foreach($request->input('section') as $title){
            $section = CourseSection::create([
                'course_id' => $request->id_course,
                'title' => $title['title']
            ]);
            $data[] = $section;
        }

        return response()->json(['message' => "Berhasil menambahkan Course Section", 'success' => true, 'data' => $data]);
    }

    public function instruktorCreateLesson(Request $request){
        $validator = Validator::make($request->all(),[
            'lesson' => 'required',
            'lesson.*' => 'required',
            'content' => 'required',
            'content.*' => 'required|file',
        ]);

        if($validator->fails()){
            return response()->json(['message' => $validator->errors()->all(), 'success' => false]);
        }

        try{
            $lessonList = json_decode($request->input("lesson"), true);
            $contentList = $request->file('content');
            //perulangan file contenct dan ambil indexnya
            foreach($contentList as $index => $content){
                $nmContent = time() . $index . '_' . $content->getClientOriginalName();
                $content->move(public_path('file'), $nmContent);

                CourseLesson::create([
                    'course_section_id' => $lessonList[$index]['id_section'], //karena $lessonList itu variabel list dan jumlah indexnya sama dgn file content jadi langsung panggil seperti ini
                    'title' => $lessonList[$index]['title'],
                    'content_type' => $lessonList[$index]['type'],
                    'content' => $nmContent
                ]);
            }
            return response()->json(['message' => "Berhasil menambahkan Lesson", 'success' => true]);
        }catch(Exception $e){
            return response()->json(['message' => $e->getMessage(), 'success' => false]);
        }
    }

    public function instruktorCourseUpdate(Request $request){
        $validator = Validator::make($request->all(),[
            'id_course' => 'required|numeric',
            'title' => 'required',
            'description' => 'required',
            'thumbnail' => 'nullable|image|mimes:jpg,jpeg,png',
            'price' => 'required|numeric'
        ]);

        if($validator->fails()){
            return response()->json(['message' => $validator->errors()->all(), 'success' => false]);
        }

        $course = Course::where('id', $request->id_course)->first();
        if($request->hasFile('thumbnail')){
            $thumbnail = $request->file('thumbnail');
            $nmthumbnail = time() . '_' . $thumbnail->getClientOriginalName();
            $thumbnail->move(public_path('images'), $nmthumbnail);
        }else{
            $nmthumbnail = $course->thumbnail;
        }

        $course->update([
            'title' => $request->title,
            'description' => $request->description,
            'thumbnail' => $nmthumbnail,
            'price' => $request->price
        ]);

        return response()->json(['message' => "Course berhasil di update", 'success' => true]);
    }

    public function instruktorSectionLessonUpdate(Request $request){
        $validator = Validator::make($request->all(),[
            'id_section' => 'required|numeric',
            'title' => 'required',
            'lesson' => 'required', //list
            'lesson.*' => 'required',
            'old_content' => 'nullable', //nama kontent sebelunya yg akan di unlink| list
            'old_content.*' => 'nullable',
            'content' => 'nullable', //list | file
            'content.*' => 'nullable|file',
        ]);

        if($validator->fails()){
            return response()->json(['message' => $validator->errors()->all(), 'success' => false]);
        }

        try{
            CourseSection::where('id', $request->id_section)->update([
                'title' => $request->title
            ]);

            $lessonList = json_decode($request->input('lesson'), true); //simpan isi data lesson ke list
            //update data lesson terlebih dahulu
            foreach($lessonList as $lesson){
                CourseLesson::where('id',$lesson['id_lesson'])->update([
                    'course_section_id' => $lesson['id_section'],
                    'title' => $lesson['title'],
                    'content_type' => $lesson['type'],
                ]);
            }

            // jika ada request list file content lesson
            if($request->hasFile('content')){
                $oldContent = json_decode($request->input('old_content'), true); //simpan nama content berupa list sebelumnya yg akan di unlink
                //perulangan file contenct dan ambil indexnya
                foreach($request->file('content') as $index => $content){
                    if(file_exists(public_path('file/'.$oldContent[$index]['nama_content']))){
                        unlink(public_path('file/'.$oldContent[$index]['nama_content'])); //lalu unlink file content lama
                    }

                    $nmContent = time() . $index . '_' . $content->getClientOriginalName();
                    CourseLesson::where('content', $oldContent[$index]['nama_content'])->update([ //update nama file content berdasarkan nama content lama
                        'content' => $nmContent
                    ]);
                }
            }

            return response()->json(['message' => "Bagian dan Pelajaran berhasil di update", 'success' => true]);
        }catch(Exception $e){
            return response()->json(['message' => $e->getMessage(), 'success' => false]);
        }
    }

    public function instruktorDestroySectionLesson($id){
        $lessonList = CourseLesson::where('course_section_id', $id)->get();
        foreach($lessonList as $lesson){
            if(file_exists(public_path('file/'.$lesson->content))){
                unlink(public_path('file/'.$lesson->content));
            }
            $lesson->delete();
        }

        CourseSection::where('id', $id)->delete();
        return response()->json(['message' => "Bagian Khursus telah di hapus", 'success' => true]);
    }

    public function instruktorDestroyCourse($id){
        $course = Course::with('courseSection.courseLesson')->where('id', $id)->first();
        //gunakan nama function ormnya (courseSection bukan course_section) karena kita bukan return dlm bentuk json
        foreach($course->courseSection as $section){
            foreach($section->courseLesson as $lesson){
                if(file_exists(public_path('file/'.$lesson->content))){
                    unlink(public_path('file/'.$lesson->content));
                }
                CourseLesson::where('id', $lesson->id)->delete();
            }
            CourseSection::where('id', $section->id)->delete();
        }
        if(file_exists(public_path('images/'.$course->thumbnail))){
            unlink(public_path('images/'.$course->thumbnail));
        }
        $course->delete();

        return response()->json(['message' => "Anda telah menghapus Course", 'success' => true]);
    }

    public function adminIndex(){
        $data = Course::with(['courseSection.courseLesson','user','enrollment.user','enrollment.course.user','enrollment.course.courseSection.courseLesson','enrollment.course' => function($query){
            $query->withCount(['transaksi' => function($query){
                $query->where('status','settlement');
            },'courseSection']);
        },'enrollment.course.courseSection' => function($query){
            $query->withCount('courseLesson');
        }])->withCount(['transaksi' => function($query){
            $query->where('status','settlement');
        },'courseSection'])->get();

        return response()->json(['message' => "Menampilkan semua course", 'success' => true, 'data' => $data]);
    }

    public function adminConfirm(Request $request){
        $validator = Validator::make($request->all(),[
            'id_course' => 'required|numeric',
            'status' => 'required',
        ]);

        if($validator->fails()){
            return response()->json(['message' => $validator->errors()->all(), 'success' => false]);
        }

        $data = Course::where('id', $request->id_course)->update([
            'status' => $request->status,
        ]);

        return response()->json(['message' => "Berhasil mengupdate status Khursus", 'success' => true, 'data' => $data]);
    }

    public function studentIndex(){
        $data = Course::with('courseSection','user')->withCount(['transaksi' => function($query){
            $query->where('status','settlement');
        },'courseSection'])->where('status','published')->get();

        return response()->json(['message' => "Menampilkan semua khursus tersedia", 'success' => true, 'data' => $data]);
    }
}
