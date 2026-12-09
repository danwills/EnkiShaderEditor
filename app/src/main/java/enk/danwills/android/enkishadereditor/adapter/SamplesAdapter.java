package enk.danwills.android.enkishadereditor.adapter;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.ImageView;
import android.widget.TextView;

import enk.danwills.android.enkishadereditor.R;

public class SamplesAdapter extends BaseAdapter {
	public static final class Sample {
		public final int resId;
		public final int thumbId;
		public final float quality;
		public final String name;
		public final String rationale;

		private Sample(
				int resId,
				int thumbId,
				String name,
				String rationale) {
			this(resId, thumbId, name, rationale, 1f);
		}

		private Sample(
				int resId,
				int thumbId,
				String name,
				String rationale,
				float quality) {
			this.resId = resId;
			this.thumbId = thumbId;
			this.name = name;
			this.rationale = rationale;
			this.quality = quality;
		}
	}

	private final Sample[] samples;

	public SamplesAdapter(Context context) {
		samples = new Sample[]{
				new Sample(R.raw.sample_battery,
						R.drawable.thumbnail_battery,
						context.getString(R.string.sample_battery_name),
						context.getString(R.string.sample_battery_rationale)),
				new Sample(R.raw.sample_camera_back,
						R.drawable.thumbnail_camera_back,
						context.getString(R.string.sample_camera_back_name),
						context.getString(R.string.sample_camera_back_rationale)),
				new Sample(R.raw.sample_circles,
						R.drawable.thumbnail_circles,
						context.getString(R.string.sample_circles_name),
						context.getString(R.string.sample_circles_rationale)),
				new Sample(R.raw.sample_cloudy_conway,
						R.drawable.thumbnail_cloudy_conway,
						context.getString(R.string.sample_cloudy_conway_name),
						context.getString(R.string.sample_cloudy_conway_rationale),
						.125f),
				new Sample(R.raw.sample_crt_source,
						R.drawable.thumbnail_crt_source,
						context.getString(R.string.sample_crt_source_name),
						context.getString(R.string.sample_crt_source_rationale),
						0.5f),
				new Sample(R.raw.sample_demo_writer,
						R.drawable.thumbnail_demo_writer,
						context.getString(R.string.sample_demo_writer_name),
						context.getString(R.string.sample_demo_writer_rationale)),
				new Sample(R.raw.sample_electric_fade,
						R.drawable.thumbnail_electric_fade,
						context.getString(R.string.sample_electric_fade_name),
						context.getString(R.string.sample_electric_fade_rationale),
						.125f),
				new Sample(R.raw.sample_game_of_life,
						R.drawable.thumbnail_game_of_life,
						context.getString(R.string.sample_game_of_life_name),
						context.getString(R.string.sample_game_of_life_rationale),
						.125f),
				new Sample(R.raw.sample_gles_300,
						R.drawable.thumbnail_default,
						context.getString(R.string.sample_gles_300_name),
						context.getString(R.string.sample_gles_300_rationale)),
				new Sample(R.raw.sample_gravity,
						R.drawable.thumbnail_gravity,
						context.getString(R.string.sample_gravity_name),
						context.getString(R.string.sample_gravity_rationale)),
				new Sample(R.raw.sample_gyroscope,
						R.drawable.thumbnail_gyroscope,
						context.getString(R.string.sample_gyroscope_name),
						context.getString(R.string.sample_gyroscope_rationale)),
				new Sample(R.raw.sample_life_viewer,
						R.drawable.thumbnail_life_viewer,
						context.getString(R.string.sample_life_viewer_name),
						context.getString(R.string.sample_life_viewer_rationale)),
				new Sample(R.raw.sample_light,
						R.drawable.thumbnail_light,
						context.getString(R.string.sample_light_name),
						context.getString(R.string.sample_light_rationale)),
				new Sample(R.raw.sample_linear,
						R.drawable.thumbnail_linear,
						context.getString(R.string.sample_linear_name),
						context.getString(R.string.sample_linear_rationale)),
				new Sample(R.raw.sample_magnetic,
						R.drawable.thumbnail_magnetic,
						context.getString(R.string.sample_magnetic_name),
						context.getString(R.string.sample_magnetic_rationale)),
				new Sample(R.raw.sample_mic,
						R.drawable.thumbnail_mic,
						context.getString(R.string.sample_mic_name),
						context.getString(R.string.sample_mic_rationale)),
				new Sample(R.raw.sample_module_viewer,
						R.drawable.thumbnail_module_viewer,
						context.getString(R.string.sample_module_viewer_name),
						context.getString(R.string.sample_module_viewer_rationale),
						0.5f),
				new Sample(R.raw.sample_notepad,
						R.drawable.thumbnail_notepad,
						context.getString(R.string.sample_notepad_name),
						context.getString(R.string.sample_notepad_rationale),
						0.5f),
				new Sample(R.raw.sample_orientation,
						R.drawable.thumbnail_orientation,
						context.getString(R.string.sample_orientation_name),
						context.getString(R.string.sample_orientation_rationale)),
				new Sample(R.raw.sample_pressure,
						R.drawable.thumbnail_pressure,
						context.getString(R.string.sample_pressure_name),
						context.getString(R.string.sample_pressure_rationale)),
				new Sample(R.raw.sample_proximity,
						R.drawable.thumbnail_proximity,
						context.getString(R.string.sample_proximity_name),
						context.getString(R.string.sample_proximity_rationale)),
				new Sample(R.raw.sample_rotation_vector,
						R.drawable.thumbnail_rotation_vector,
						context.getString(R.string.sample_rotation_vector_name),
						context.getString(R.string.sample_rotation_vector_rationale)),
				new Sample(R.raw.sample_tracker,
						R.drawable.thumbnail_tracker,
						context.getString(R.string.sample_tracker_name),
						context.getString(R.string.sample_tracker_rationale),
						0.5f),
				new Sample(R.raw.sample_soundboard,
						R.drawable.thumbnail_soundboard,
						context.getString(R.string.sample_soundboard_name),
						context.getString(R.string.sample_soundboard_rationale),
						0.5f),
				new Sample(R.raw.sample_spectrum,
						R.drawable.thumbnail_spectrum,
						context.getString(R.string.sample_spectrum_name),
						context.getString(R.string.sample_spectrum_rationale)),
				new Sample(R.raw.sample_swirl,
						R.drawable.thumbnail_swirl,
						context.getString(R.string.sample_swirl_name),
						context.getString(R.string.sample_swirl_rationale)),
				new Sample(R.raw.sample_texture,
						R.drawable.thumbnail_texture,
						context.getString(R.string.sample_texture_name),
						context.getString(R.string.sample_texture_rationale)),
				new Sample(R.raw.sample_touch,
						R.drawable.thumbnail_touch,
						context.getString(R.string.sample_touch_name),
						context.getString(R.string.sample_touch_rationale)),
		};
	}

	@Override
	public int getCount() {
		return samples.length;
	}

	@Override
	public Sample getItem(int position) {
		return samples[position];
	}

	@Override
	public long getItemId(int position) {
		return 0;
	}

	@Override
	public View getView(int position, View convertView, ViewGroup parent) {
		if (convertView == null) {
			convertView = LayoutInflater
					.from(parent.getContext())
					.inflate(R.layout.row_sample, parent, false);
		}

		ViewHolder holder = getViewHolder(convertView);
		Sample sample = samples[position];

		holder.thumbnail.setImageResource(sample.thumbId);
		holder.name.setText(sample.name);
		holder.rationale.setText(sample.rationale);

		return convertView;
	}

	private ViewHolder getViewHolder(View view) {
		ViewHolder holder;
		if ((holder = (ViewHolder) view.getTag()) == null) {
			holder = new ViewHolder();
			holder.thumbnail = view.findViewById(R.id.thumbnail);
			holder.name = view.findViewById(R.id.name);
			holder.rationale = view.findViewById(R.id.rationale);
			view.setTag(holder);
		}

		return holder;
	}

	private static final class ViewHolder {
		private ImageView thumbnail;
		private TextView name;
		private TextView rationale;
	}
}
