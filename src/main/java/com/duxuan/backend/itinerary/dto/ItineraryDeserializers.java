package com.duxuan.backend.itinerary.dto;

import com.duxuan.backend.itinerary.ItineraryStatus;
import java.math.BigDecimal;
import tools.jackson.core.JsonParser;
import tools.jackson.core.JsonToken;
import tools.jackson.databind.DeserializationContext;
import tools.jackson.databind.ValueDeserializer;

public final class ItineraryDeserializers {

	private ItineraryDeserializers() {
	}

	public static class StrictInteger extends ValueDeserializer<Integer> {
		@Override
		public Integer deserialize(JsonParser parser, DeserializationContext context) {
			JsonToken token = parser.currentToken();
			if (token == JsonToken.VALUE_NUMBER_INT || token == JsonToken.VALUE_NUMBER_FLOAT
					|| token == JsonToken.VALUE_STRING) {
				try {
					String value = parser.getValueAsString().trim();
					return new BigDecimal(value).intValueExact();
				} catch (ArithmeticException | IllegalArgumentException ex) {
					return context.reportInputMismatch(Integer.class, "Giá trị phải là số nguyên hợp lệ");
				}
			}
			return context.reportInputMismatch(Integer.class, "Giá trị phải là số nguyên hợp lệ");
		}
	}

	public static class StrictStatus extends ValueDeserializer<ItineraryStatus> {
		@Override
		public ItineraryStatus deserialize(JsonParser parser, DeserializationContext context) {
			if (parser.currentToken() == JsonToken.VALUE_STRING) {
				try {
					return ItineraryStatus.valueOf(parser.getString());
				} catch (IllegalArgumentException ex) {
					return context.reportInputMismatch(ItineraryStatus.class, "Trạng thái lịch trình không hợp lệ");
				}
			}
			return context.reportInputMismatch(ItineraryStatus.class, "Trạng thái lịch trình không hợp lệ");
		}
	}
}
