package com.pingyi.screentranslate.ui

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.TextView
import androidx.recyclerview.widget.RecyclerView
import com.pingyi.screentranslate.R
import com.pingyi.screentranslate.engine.BilingualBlock

class BilingualAdapter : RecyclerView.Adapter<BilingualAdapter.VH>() {

    private var items: List<BilingualBlock> = emptyList()

    fun submit(list: List<BilingualBlock>) {
        items = list
        notifyDataSetChanged()
    }

    class VH(v: View) : RecyclerView.ViewHolder(v) {
        val source: TextView = v.findViewById(R.id.tv_source)
        val translation: TextView = v.findViewById(R.id.tv_translation)
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): VH =
        VH(LayoutInflater.from(parent.context).inflate(R.layout.item_bilingual, parent, false))

    override fun onBindViewHolder(holder: VH, position: Int) {
        val b = items[position]
        holder.source.text = b.source
        holder.translation.text = b.translation
    }

    override fun getItemCount(): Int = items.size
}
