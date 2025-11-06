<?php

namespace App\Http\Controllers;

use App\Models\Course;
use App\Models\Enrollment;
use App\Models\Transaction;
use Exception;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Validator;

class PaymentApiController extends Controller
{
    protected $serverKey;
    function __construct()
    {
        $this->serverKey = config('midtrans.server_key');
    }

    public function studentIndex(Request $request){
        $user = $request->user();
        $data = Transaction::with(['user','course.user','course.courseSection',
        'course' => function($query){
            $query->withCount(['transaksi' => function($query){
                $query->where('status','settlement');
            },'courseSection']);
        },'course.courseSection' => function($query){
            $query->withCount('courseLesson');
        }])->where('id_user', $user->id)->get();
        return response()->json(['message' => "Menampilkan transaksi anda", 'success' => true, 'data' => $data]);
    }

    public function studentOrderCourse(Request $request){
        $validator = Validator::make($request->all(),[
            'id_course' => 'required',
            'payment_type' => 'required',
            'bank' => 'nullable',
            'store' => 'nullable'
        ]);

        if($validator->fails()){
            return response()->json(['message' => $validator->errors()->all(), 'success' => false]);
        }

        $course = Course::where('id', $request->id_course)->first();
        $user = $request->user();
        $orderID = 'Order-' . $course->id . time();

        try{
            if($request->payment_type == "bank_transfer"){
                $response = Http::withBasicAuth($this->serverKey, '')->post("https://api.sandbox.midtrans.com/v2/charge",[
                    'payment_type' => $request->payment_type,
                    'transaction_details' => [
                        'order_id' => $orderID,
                        'gross_amount' => $course->price
                    ],
                    'bank_transfer' => [
                        'bank' => $request->bank
                    ],
                    'customer_details' => [
                        'first_name' => $user->name,
                        'email' => $user->email
                    ]
                ]);

                $json = $response->json();
                if($response->successful()){
                    $payment = Transaction::create([
                        'id_user' => $user->id,
                        'course_id' => $course->id,
                        'order_id' => $json['order_id'],
                        'total' => $json['gross_amount'],
                        'payment_type' => $json['payment_type'],
                        'payment_chanel' => $json['va_numbers'][0]['bank'],
                        'payment_code' => $json['va_numbers'][0]['va_number'],
                        'status' => $json['transaction_status'],
                        'expire' => $json['expiry_time']
                    ]);

                    $data = Transaction::with(['user','course.courseSection','course.user',
                    'course' => function($query){
                        $query->withCount(['transaksi' => function($query){
                            $query->where('status','settlement');
                        },'courseSection']);
                    }])->where('id', $payment->id)->first();

                    return response()->json(['message' => $json['status_message'], 'success' => true, 'data' => $data]);
                }else{
                    return response()->json(['message' => $json['status_message'], 'success' => false]);
                }
            }else if($request->payment_type == "gopay"){
                $response = Http::withBasicAuth($this->serverKey, '')->post("https://api.sandbox.midtrans.com/v2/charge",[
                    'payment_type' => $request->payment_type,
                    'transaction_details' => [
                        'order_id' => $orderID,
                        'gross_amount' => $course->price,
                    ],
                    'customer_details' => [
                        'first_name' => $user->name,
                        'email' => $user->email
                    ]
                ]);

                $json = $response->json();
                if($response->successful()){
                    $payment = Transaction::create([
                        'id_user' => $user->id,
                        'course_id' => $course->id,
                        'order_id' => $json['order_id'],
                        'total' => $json['gross_amount'],
                        'payment_type' => $json['payment_type'],
                        'payment_chanel' => $json['payment_type'],
                        'payment_code' => $json['actions'][1]['url'],
                        'status' => $json['transaction_status'],
                        'expire' => $json['expiry_time']
                    ]);

                    $data = Transaction::with(['user','course.courseSection','course.user',
                    'course' => function($query){
                        $query->withCount(['transaksi' => function($query){
                            $query->where('status','settlement');
                        },'courseSection']);
                    }])->where('id', $payment->id)->first();

                    return response()->json(['message' => $json['status_message'], 'success' => true, 'data' => $data]);
                }else{
                    return response()->json(['message' => $json['status_message'], 'success' => false]);
                }
            }else if($request->payment_type == 'cstore'){
                $response = Http::withBasicAuth($this->serverKey, '')->post("https://api.sandbox.midtrans.com/v2/charge",[
                    'payment_type' => $request->payment_type,
                    'transaction_details' => [
                        'order_id' => $orderID,
                        'gross_amount' => $course->price
                    ],
                    'cstore' => [
                        'store' => $request->store
                    ],
                    'customer_details' => [
                        'first_name' => $user->name,
                        'email' => $user->email
                    ]
                ]);

                $json = $response->json();
                if($response->successful()){
                    $payment = Transaction::create([
                        'id_user' => $user->id,
                        'course_id' => $course->id,
                        'order_id' => $json['order_id'],
                        'total' => $json['gross_amount'],
                        'payment_type' => $json['payment_type'],
                        'payment_chanel' => $json['store'],
                        'payment_code' => $json['payment_code'],
                        'status' => $json['transaction_status'],
                        'expire' => $json['expiry_time']
                    ]);

                    $data = Transaction::with(['user','course.courseSection','course.user',
                    'course' => function($query){
                        $query->withCount(['transaksi' => function($query){
                            $query->where('status','settlement');
                        },'courseSection']);
                    }])->where('id', $payment->id)->first();

                    return response()->json(['message' => $json['status_message'], 'success' => true, 'data' => $data]);
                }else{
                    return response()->json(['message' => $json['status_message'], 'success' => false]);
                }
            }else{
                return response()->json(['message' => "Metode pembayaran masih belum support", 'success' => false]);
            }
        }catch(Exception $e){
            return response()->json(['message' => $e->getMessage(), 'success' => false]);
        }
    }

    public function cekStatus(Request $request){
        $validator = Validator::make($request->all(),[
            'order_id' => 'required'
        ]);

        if($validator->fails()){
            return response()->json(['message' => $validator->errors()->all(), 'success' => false]);
        }

        $orderID = $request->get('order_id');
        try{
            $response = Http::withBasicAuth($this->serverKey, '')->get("https://api.sandbox.midtrans.com/v2/$orderID/status");

            $json = $response->json();
            if($response->successful()){
                if($json['transaction_status'] == "settlement"){
                    $payment = Transaction::where('order_id', $json['order_id'])->first();
                    $payment->status = $json['transaction_status'];
                    Enrollment::create([
                        'id_user' => $payment->id_user,
                        'course_id' => $payment->course_id,
                        'transaction_id' => $payment->id,
                        'status' => 'active'
                    ]);
                    $payment->save();
                }else if($json['transaction_status'] == 'expire' || $json['transaction_status'] == 'cancel'){
                    Transaction::where('order_id', $json['order_id'])->update([
                        'status' => $json['transaction_status']
                    ]);
                }

                return response()->json(['message' => $json['status_message'], 'success' => true, 'data' => $json]);
            }else{
                return response()->json(['message' => $json['status_message'], 'success' => false]);
            }
        }catch(Exception $e){
            return response()->json(['message' => $e->getMessage(), 'success' => false]);
        }
    }

    public function adminIndex(){
        $data = Transaction::with(['user','course.user','course.courseSection',
        'course' => function($query){
            $query->withCount(['transaksi' => function($query){
                $query->where('status','settlement');
            },'courseSection']);
        },'course.courseSection' => function($query){
            $query->withCount('courseLesson');
        }])->get();
        return response()->json(['message' => "Menampilkan transaksi anda", 'success' => true, 'data' => $data]);
    }
}
