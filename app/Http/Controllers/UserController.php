<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use App\Http\Requests\ChangePasswordRequest;
use App\Http\Requests\ProfileRequest;
use Junges\Kafka\Facades\Kafka;
use Junges\Kafka\Contracts\ConsumerMessage;
use Junges\Kafka\Contracts\MessageConsumer;
use App\Models\User;

class UserController extends Controller
{


    /**
     * Index function for the list of the users except current user.
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function index(Request $request)
    {
        //pagination
        $query = User::query();

        // Exclude current user
        $currentUser = $request->user();
        if ($currentUser) {
            $query->where('id', '!=', $currentUser->id);
        }

        if ($request->filled('search')) {
            $search = $request->input('search');
            $query->where(function($q) use ($search) {
                $q->orWhere('first_name', 'like', "%$search%")
                  ->orWhere('middle_name', 'like', "%$search%")
                  ->orWhere('last_name', 'like', "%$search%")
                  ->orWhere('email', 'like', "%$search%")
                  ->orWhere('phone_number', 'like', "%$search%")
                  ->orWhere('address', 'like', "%$search%");
            });
        }
        if ($request->filled('year')) {
            $query->where('year', $request->input('year'));
        } else {
            $query->where('year', date('Y'));
        }

        $users = $query->get();
        return $this->sendResponse($users, 'Users retrieved successfully.');
    }


    /** 
     * Change password for the authenticated user.
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function changePassword(ChangePasswordRequest $request)
    {
        return $this->handleWithTryCatch(function () use ($request) {
            $data = $request->validated();

            $user = $request->user();
            if (!Hash::check($data['current_password'], $user->password)) {
                return $this->sendError('Current password is incorrect.', 403);
            }
            $user->password = Hash::make($data['new_password']);
            $user->save();
            return $this->sendResponse([], 'Password changed successfully.');
        }, 'Change password failed');
    }
    /**
     * Handle user logout.
     *
     * @return \Illuminate\Http\JsonResponse
     */
    public function logout()
    {
        return $this->handleWithTryCatch(function () {
            auth()->user()->tokens()->delete();
            return $this->sendResponse([], 'Logout successful');
        }, 'Logout failed');
    }

    /**
     * Handle the request to get the authenticated user's profile.
     *
     * @return \Illuminate\Http\JsonResponse
     */
    public function profile()
    {
        return $this->sendResponse(auth()->user(), 'User profile retrieved successfully.');
    }

    /**
     * Update the authenticated user's profile with profile picture.
     *
     * @param ProfileRequest $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function updateProfile(ProfileRequest $request)
    {
        return $this->handleWithTryCatch(function () use ($request) {
            $data = $request->validated();

            $user = $request->user();

            // Handle profile_pic upload if present
            if ($request->hasFile('profile_pic')) {
                $file = $request->file('profile_pic');
                $originalName = pathinfo($file->getClientOriginalName(), PATHINFO_FILENAME);
                $extension = $file->getClientOriginalExtension();
                $filename = $originalName . '_' . time() . '.' . $extension;

                $path = $file->storeAs('profile_pics', $filename, 'public');
                $data['profile_pic'] = $path;
            }
            $user->update($data);

            return $this->sendResponse($user, 'Profile updated successfully.');
        }, 'Profile update failed');
    }

    /**
     * Save signature for the authenticated user.
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function saveSignature(Request $request)
    {
        return $this->handleWithTryCatch(function () use ($request) {
            $data = $request->validate([
                'signature' => 'required|string',
            ]);

            $user = $request->user();
            $user->signature = $data['signature'];
            $user->save();

            return $this->sendResponse(['signature'=>$user->signature], 'Signature saved successfully.');
        }, 'Save signature failed');
    }
    /**
     * Single user information based on id
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function show($id)
    {
        $user = User::findOrFail($id);
        return $this->sendResponse($user, 'User retrieved successfully.');
    }
    /**
     * Kafka publish example
     * @return void
     */
    public function kafka()
    {
        try {
            Kafka::publish()
                ->onTopic('roles-topic')
                ->withBodyKey('message', 'Welcome to my Kafka topic!')
                ->send();

            echo '✅ Kafka message published successfully';
            exit;
        } catch (\Throwable $e) {
            echo '❌ Kafka publish failed: ' . $e->getMessage();
            exit;
        }
    }

    public function consume()
    {
        $consumer = Kafka::consumer(['test-topic'], 'laravel-group')
            ->withHandler(function (ConsumerMessage $message, MessageConsumer $consumer) {
                logger('Received message: ' . $message->getBody()['message']);
            })
            ->build();

        $consumer->consume(); // WARNING: This is a blocking call

        return response()->json(['status' => 'Consumer executed']);
        //php artisan make:command KafkaConsumer

    }
}
