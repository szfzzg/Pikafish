package com.pingyi.screentranslate.ui

import android.graphics.Color
import android.util.TypedValue
import android.view.LayoutInflater
import android.view.ViewGroup
import androidx.recyclerview.widget.RecyclerView
import com.pingyi.screentranslate.databinding.ItemBilingualBinding
import com.pingyi.screentranslate.engine.BilingualBlock

/** 双语对照块列表适配器，支持浅色（扫描结果）与深色（全屏译文）两套配色 */
class BilingualAdapter(
    private val dark: Boolean = false,
    private var scale: Float = 1f
) : RecyclerView.Adapter<BilingualAdapter.VH>() {

    private val items = ArrayList<BilingualBlock>()

    fun submit(list: List<BilingualBlock>) {
        items.clear()
        items.addAll(list)
        notifyDataSetChanged()
    }

    fun setScale(newScale: Float) {
        scale = newScale
        notifyDataSetChanged()
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): VH {
        val binding = ItemBilingualBinding.inflate(LayoutInflater.from(parent.context), parent, false)
        return VH(binding)
    }

    override fun onBindViewHolder(holder: VH, position: Int) {
        holder.bind(items[position])
    }

    override fun getItemCount(): Int = items.size

    inner class VH(private val b: ItemBilingualBinding) : RecyclerView.ViewHolder(b.root) {
        fun bind(item: BilingualBlock) {
            b.tvSource.text = item.source
            b.tvTranslation.text = item.translation
            if (dark) {
                b.root.setCardBackgroundColor(Color.parseColor("#161F38"))
                b.root.strokeColor = Color.parseColor("#26314F")
                b.tvSource.setTextColor(Color.parseColor("#98A3C0"))
                b.tvTranslation.setTextColor(Color.WHITE)
                b.divider.setBackgroundColor(Color.parseColor("#26314F"))
            } else {
                b.root.setCardBackgroundColor(Color.WHITE)
                b.root.strokeColor = Color.parseColor("#E7E9F2")
                b.tvSource.setTextColor(Color.parseColor("#6B7186"))
                b.tvTranslation.setTextColor(Color.parseColor("#15182B"))
                b.divider.setBackgroundColor(Color.parseColor("#EEF0F6"))
            }
            b.tvSource.setTextSize(TypedValue.COMPLEX_UNIT_SP, (if (dark) 13f else 13.5f) * scale)
            b.tvTranslation.setTextSize(TypedValue.COMPLEX_UNIT_SP, (if (dark) 17f else 16.5f) * scale)
        }
    }
}
