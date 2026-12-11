/*
 * SPDX-FileCopyrightText: 2026 NewPipe e.V. <https://newpipe-ev.de>
 * SPDX-License-Identifier: GPL-3.0-or-later
 */

package net.newpipe.app.platform

import android.content.Context
import co.touchlab.kermit.Logger
import java.util.concurrent.ConcurrentHashMap

/**
 * Type-safe registry allowing the Android host module to wire platform host bridges directly
 * without relying on runtime reflection or risking R8 tree-shaking in minified builds.
 */
object HostRegistry {
    private val factories = ConcurrentHashMap<Class<*>, (Context) -> Any>()

    fun <T : Any> register(hostClass: Class<T>, factory: (Context) -> T) {
        factories[hostClass] = factory
    }

    inline fun <reified T : Any> register(noinline factory: (Context) -> T) {
        register(T::class.java, factory)
    }

    fun <T : Any> create(hostClass: Class<T>, context: Context): T? {
        val factory = factories[hostClass] ?: return null
        return hostClass.cast(factory(context))
    }
}

internal inline fun <reified T : Any> loadHost(context: Context, className: String): T? = HostRegistry.create(T::class.java, context)
    ?: runCatching {
        Class.forName(className)
            .getDeclaredConstructor(Context::class.java)
            .newInstance(context) as T
    }.onFailure { error ->
        Logger.w(
            messageString = "No host ${T::class.simpleName} found, skipping host-side changes",
            throwable = error
        )
    }.getOrNull()
