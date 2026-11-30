Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048687;
	b=A+RrWIW1Q0uBJ04g1d4f/hQG0HuvJdF3HZ7cyIuyysbNItMwKd6c4YfbKBbt07JefEy+
	 dQM7XfrEMATVR0ffLFjsdCCjtfLE3a/HW4mXhTT+QnvCL3TOKX/O3iuaq8Edy8RKESgJz
	 DyhXmzodB3ORo5+tcqmWx2nQmLJQ7v0aojGeh5u/9q105toOjQOKTMtNK0pNuj3w7M4fU
	 BU+WCZvqeVtM/Le2c/Apo1vtShUEOgplJY6G9ucajfy3D6/quSlQcNYpGfDi9oaDhfuer
	 tj7w4FajDIjF4IklvVK+SH9W8i7Efrbz+W6t7jBt27BZxZ8iSW/j0T72idSPTrl74Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3d0ZE6KvSgnJuJeRTGCDP+W6X5fff3xjYtSMSGGiXU0=;
	b=b0fSALx8yvYnxxXW6LI5JIDsfjaLg/4zKHF6yD4FbjGyChvlHAbIqKCJmiWNEwr2t4mN
	 NmRRCrPklkgiH7FDMA3NdIiPu89PJGf/LoepqYSmnrHmFphdr5fIjyvkQ5wYch6dkM4Gr
	 jJXFyJ00RyBm2dxzZPvKipRMssyAu/L7h48OwgEmDFhStyqFbgLOqJcYeUqsYT3uNPwTu
	 gjwJvobJrCO/xULNzXYZ9rVPx9H6TEmQzbPEirNDaGUd99FIF3DaGapfuNNKD2ZuY/nI5
	 yWu2fto1FGKkHYrAqIhmbJVkgScJssKCT4EIfn2gxo6QyE21pfnX2JS600PjGz5M0MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozYHmOEX;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B4DB606A327
	for <timestamp@lists.linux.dev>; Mon, 30 Nov 2026 14:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B4DB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozYHmOEX
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c84abcb549so416778f8f.1
        for <timestamp@lists.linux.dev>; Mon, 30 Nov 2026 06:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796048685; x=1796653485; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3d0ZE6KvSgnJuJeRTGCDP+W6X5fff3xjYtSMSGGiXU0=;
        b=ozYHmOEXZujXQiIjA+C//OTEdWYscvGsVD2m/pYayrZk24loo1SO/foOsRNX8DeRhW
         X7LAMhwSrsRJlOlFfXN0rJWfKg35SCx4sOBn3rqcnmDG6CL2pbWtZa0+d+V/6G5zncuh
         dt3DO1bNUaQYY/QJRiNace9gYeXtv0z+Jk6Beww8Ay6BESIt5dFrn3meKrtKHptbLnD6
         eYjYYuqdw5o8qcleeRpR0xgMUDVQisr214W4OeUk1ZTVfMPH6Fl6K3luK5wJb9B9U7NA
         2xxIFZAedRHq8afee7zCYwWCyuNc9k7kjhAKve23Y9QvroSAdMT+fWJ+/gLGg/v7L9oW
         o77g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048685; x=1796653485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3d0ZE6KvSgnJuJeRTGCDP+W6X5fff3xjYtSMSGGiXU0=;
        b=uRjXNhvMC+X+skSfyOQC58Pt4IHKwEahLq9eSOk8rhfLxnZsqzsnWNiQOGmqG9SWnY
         ZOjPrWH34CrvGp2MFZVZZcxSV0D/MloAhvb2HjMQcH1PgS77WoMGCVMikGKWYWrhS0r+
         ed6cmxtv7fqU49EkqnK3QIBbeSzByyuulmlmc6zdQULL1w2IxGBblQzWzCrkIr4Sj9Md
         +2feveTtLG0CYorrCYLvUy3CYZOhTE9wTs5HIkCQHi0EQqkplnkuy5zkm2fth9jNbezM
         tPqpjCiP1gxTAW4T+aCYtTybLWA5zg6IWez53fSJ+I6QxgUuUwcmUmF0AvvL0Lu+9tHa
         y9tw==
X-Forwarded-Encrypted: i=1; AL+hErHWJdUAKCezUGN7y4hpBwyM1adpYU22hnHPGut6KvNKXU7og8d8hcYciUBUacIzQbldJvXVzN3tZ70=@lists.linux.dev
X-Gm-Message-State: APuU4Z/IyaM0ufCrQ7ToylvLoVVcrqP4LprLEJ0E9Hykr2MEMz1QBw8m
	2SwO8n9MRtXRoqlngSyDMfHOpQXRaboD6Yr1LFindqIkjRabYPoZuAk+
X-Gm-Gg: AZFdTZdUKlviq9t5MIFl8Xwl6qxHFLxKK+PDeh6TkgLyrJVtkWlUIpDogdK0dgI7Hjt
	YMAMPzwf9FBWTMGZzijjmX4YxsKDhZu+hLr/rpOEv+PIqZPrOJbHVqiBa6OeafBnyhX0hxJf7+q
	kQjpMFOiHjuOX8OPD1uxBIddOgw1sESSizqRM+qLdm18MGLrR+kQUgQn6Y1DLLQ7zc10HgsCBSu
	IH2RzdDPOtOGw6zJKQ5RldmgkUD1N4ouw8dEY2zZYdZJap5xp9PcWjuuYIiP8c2v8xIt+h9Ln8a
	WTCCY8Xt89769rsucfEPFmTWKTUIcafe7Yz881TOF0YZ3vI8NcWLBoNLKcjKGG9JRkyvmIhWRfU
	onXpISmUiyQHTuL4ev8KsTTrw3u9xHQ5qnv0MgmNZOeCicYJuO3dymV21I+WrS/2oinCXvMXD+T
	7sifhkzuNy4WLTLVkjeE5KcUoLMfv0cv8fLgURqmMCnED06HrFdi9eGoi4AWCaDy+iuVcfEd+GU
	/0LhFVaTzIpIPrvMRATMF5GYsbRTcyFnRRQjXQQkPN1XTaXw5N53lGG5u0kg+vfLMz5GEyfxrfZ
	nceiIsWaf9etHfBdfdVVuh3W4HXZLZwY/hHezmqS5cTcEmul811N8Db06VzmWTk=
X-Received: by 2002:a05:6000:29d5:b0:4aa:5833:c0fd with SMTP id ffacd0b85a97d-4abb58ec23cmr38758326f8f.52.1796048685406;
        Mon, 30 Nov 2026 06:24:45 -0800 (PST)
Received: from localhost.localdomain ([104.28.180.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm62407055f8f.56.2026.11.30.06.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:24:45 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Kent Gibson <warthog618@gmail.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org
Subject: [PATCH 3/3] gpiolib: cdev: report HTE timestamps in the CLOCK_REALTIME domain
Date: Mon, 30 Nov 2026 16:24:35 +0200
Message-ID: <20261130142435.1292201-4-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130142435.1292201-1-eli.gavril@gmail.com>
References: <20261130142435.1292201-1-eli.gavril@gmail.com>
X-Mailing-List: timestamp@lists.linux.dev
List-Id: <timestamp.lists.linux.dev>
List-Post: <mailto:timestamp@lists.linux.dev>
List-Help: <mailto:timestamp+help@lists.linux.dev>
List-Subscribe: <mailto:timestamp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:timestamp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:timestamp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

HTE timestamps are in the provider's counter epoch, which user space
cannot convert to wall-clock time.

Requesting GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE together with
GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME is rejected with -EINVAL today.
Accept it and report the HTE timestamp correlated to CLOCK_REALTIME; a
provider that cannot correlate reports 0.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 .../gpio/gpio-v2-get-line-ioctl.rst           |  3 ++-
 drivers/gpio/gpiolib-cdev.c                   | 21 ++++++++-----------
 include/uapi/linux/gpio.h                     |  4 +++-
 3 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/Documentation/userspace-api/gpio/gpio-v2-get-line-ioctl.rst b/Documentation/userspace-api/gpio/gpio-v2-get-line-ioctl.rst
index 6615d6ced755..b05c5b8f374e 100644
--- a/Documentation/userspace-api/gpio/gpio-v2-get-line-ioctl.rst
+++ b/Documentation/userspace-api/gpio/gpio-v2-get-line-ioctl.rst
@@ -77,7 +77,8 @@ The edge flags, ``GPIO_V2_LINE_FLAG_EDGE_xxx``, require
 and falling edges.  Requesting edge detection from a line that does not support
 it is an error (**ENXIO**).
 
-Only one event clock flag, ``GPIO_V2_LINE_FLAG_EVENT_CLOCK_xxx``, may be set.
+Only one event clock flag, ``GPIO_V2_LINE_FLAG_EVENT_CLOCK_xxx``, may be set,
+except HTE with REALTIME, which gives HTE timestamps in ``CLOCK_REALTIME``.
 If none are set then the event clock defaults to ``CLOCK_MONOTONIC``.
 The ``GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE`` flag requires supporting hardware
 and a kernel with ``CONFIG_HTE`` set.  Requesting HTE from a device that
diff --git a/drivers/gpio/gpiolib-cdev.c b/drivers/gpio/gpiolib-cdev.c
index ceecce572a52..efec7fdb20ab 100644
--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -567,11 +567,11 @@ static void linereq_put_event(struct linereq *lr,
 
 static u64 line_event_timestamp(struct line *line)
 {
-	if (test_bit(GPIOD_FLAG_EVENT_CLOCK_REALTIME, &line->desc->flags))
-		return ktime_get_real_ns();
-	else if (IS_ENABLED(CONFIG_HTE) &&
-		 test_bit(GPIOD_FLAG_EVENT_CLOCK_HTE, &line->desc->flags))
+	if (IS_ENABLED(CONFIG_HTE) &&
+	    test_bit(GPIOD_FLAG_EVENT_CLOCK_HTE, &line->desc->flags))
 		return line->timestamp_ns;
+	else if (test_bit(GPIOD_FLAG_EVENT_CLOCK_REALTIME, &line->desc->flags))
+		return ktime_get_real_ns();
 
 	return ktime_get_ns();
 }
@@ -680,7 +680,10 @@ static enum hte_return process_hw_ts(struct hte_ts_data *ts, void *p)
 		return HTE_CB_HANDLED;
 
 	line = p;
-	line->timestamp_ns = ts->tsc;
+	if (test_bit(GPIOD_FLAG_EVENT_CLOCK_REALTIME, &line->desc->flags))
+		line->timestamp_ns = ts->realtime_ns;
+	else
+		line->timestamp_ns = ts->tsc;
 	line->raw_level = ts->raw_level;
 	lr = line->req;
 
@@ -1176,12 +1179,6 @@ static int gpio_v2_line_flags_validate(u64 flags)
 	    (flags & GPIO_V2_LINE_FLAG_OUTPUT))
 		return -EINVAL;
 
-	/* Only allow one event clock source */
-	if (IS_ENABLED(CONFIG_HTE) &&
-	    (flags & GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME) &&
-	    (flags & GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE))
-		return -EINVAL;
-
 	/* Edge detection requires explicit input. */
 	if ((flags & GPIO_V2_LINE_EDGE_FLAGS) &&
 	    !(flags & GPIO_V2_LINE_FLAG_INPUT))
@@ -2319,7 +2316,7 @@ static int gpio_desc_to_lineinfo(struct gpio_desc *desc,
 
 	if (test_bit(GPIOD_FLAG_EVENT_CLOCK_REALTIME, &dflags))
 		info->flags |= GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME;
-	else if (test_bit(GPIOD_FLAG_EVENT_CLOCK_HTE, &dflags))
+	if (test_bit(GPIOD_FLAG_EVENT_CLOCK_HTE, &dflags))
 		info->flags |= GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE;
 
 	debounce_period_us = READ_ONCE(desc->debounce_period_us);
diff --git a/include/uapi/linux/gpio.h b/include/uapi/linux/gpio.h
index 5515b718886e..eef4e388b2ea 100644
--- a/include/uapi/linux/gpio.h
+++ b/include/uapi/linux/gpio.h
@@ -67,7 +67,9 @@ struct gpiochip_info {
  * @GPIO_V2_LINE_FLAG_BIAS_DISABLED: line has bias disabled
  * @GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME: line events contain REALTIME timestamps
  * @GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE: line events contain timestamps from
- * the hardware timestamping engine (HTE) subsystem
+ * the hardware timestamping engine (HTE) subsystem. If combined with
+ * GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME, the HTE timestamp is correlated
+ * to CLOCK_REALTIME when the provider supports it.
  */
 enum gpio_v2_line_flag {
 	GPIO_V2_LINE_FLAG_USED			= _BITULL(0),
-- 
2.43.0

