package com.example.ffmpeg_pigeon_mre

import MreApi

class MreApiImpl : MreApi {
    override fun sum(a: Long, b: Long): Long {
        return a + b
    }

}