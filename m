Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190296;
	b=rxhbqzsWuA4eEpguKzRu3XQrAGBcpyIWUxqMyM0D3mUFlqJcPtMG13iAiuDZNNDY02wc
	 1YbDLYTVCUfoiUIdejckqaI9M3f0GJg04WHz9T75tULejOTJSFbxt7v8P+GYpPZ7FPbFB
	 DvGx48iy9tddvmEabcz2UI6GQ4uAXSJMPhQdVoQHyxnnP8oDKWchRl9gTNuL1kFgAvQNd
	 RybI9qZayZVv5lje6ZuZg1e9UGDrQlSOiPoHNII5oxVFhexajGymYVerfZ8Z5l6HjMFdy
	 fjY2LTVghe2zXu3GHQ1OlRlsa9hTpb9ORv+Nw8B/TxUXqeo1l+EAeOQ4Bds/v4rLEmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EfFXhKyoHznzCwj/s+Z7m845civkydnP9R/zsnkjE8c=;
	b=EiNw8djBy+At3+KM/owGmp2PHuvtEp6zhGkUq+vaWpZb5UDGIOiqiId5Hp7abLR3mrUe
	 YESyEbcQyxrNOOJ8ilUgjjEiMB0fmVZ5lkIEQxGVtHoLVVHDY6AQ7y/chv0yxP6fn6KRX
	 5TsUqMv/0/JR2O5iooreAhTVetIekKXKwF5sPynvhVb2rtbiD0KZL+uGjEd5idD8THU5w
	 Eh9BGZnJqGPIb1TQGyQATIaVKMkCVfRDl02bGiQ8PeOMOy+kA+7OUMFhRFQuiqKLYK39J
	 xqxUNmSbL/Rd/izZ7Xau+2+oC9L9oPGfsjcSH8589fRGQgK7fhZS34j2iCzXSO/FAbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QWAffh1p;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4D4606A32D
	for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 19:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD4D4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QWAffh1p
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so8801825e9.0
        for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 11:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190294; x=1797795094; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EfFXhKyoHznzCwj/s+Z7m845civkydnP9R/zsnkjE8c=;
        b=QWAffh1pV2l6445gLUNUOhqumKFkjaJCfinuqVJ5C5fA1zC2XSyh0wjRpGhNOUbZjl
         o/PewNsAc72c2pxpmWp5d2fa8PEK5/I9cKYYRt0aItEv8Pm/TJpoHp3iiil4dQdH3Hl/
         pmZ8ecw8FNmKS0VtH45fzIgONVY5poR0J3A5r27ROBNJwbdudG/XL9wyNckjw1W7+ApS
         4vyDJDlTWqJXdAGHeRFNZK/W/mMQqMM2GKNPpTGaUkSKv+Qi5UTZzUlSUjXa/+nJRjzu
         9n7I7sAloGbYDT5msMj6Wd5aHM6Ih0jGUMXVQGPFTbgpVNcYi8wwcwWgH42jIvVqLLdP
         /9pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190294; x=1797795094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EfFXhKyoHznzCwj/s+Z7m845civkydnP9R/zsnkjE8c=;
        b=eQEX4xCwISLO/JKaB3Mx+LvOeRskGqiJ4F68eZ/xHscmQF6DHrMQYg81m09S0B+ud+
         XU6QbVKRVkllrrBO4be0qB9p76+kW5mJnxdGoSYAkN5QWqprj2BW04SplGTB/J9YZl2H
         OTNS+iQkxIQIi+2AUzOViruKtoPRt2IIkKKUUjUWDtE68+Ir3QFMWYP8en3xnlpRqXaI
         b3Koyblh0k/xFGgNEm9Mi3veFdz/8CPS0upsB+uM8XJWG/DotXWY83AxYKAtkzDM7Aga
         IpZcJFIBjzhEEaoCPJ52bQJ1QtIP6CUraaI/5hA7fTVgyf5ClkFPpCwbk62QARMVQmNp
         duOg==
X-Forwarded-Encrypted: i=1; AL+hErFWfChHJcPEaj+iS5ETzrCsf+yEci213FoGrJM1K/L/nduwIGGVog5xR4i3LBXW21FxZBcmBcb/CJ4=@lists.linux.dev
X-Gm-Message-State: APuU4Z8Xi4n+L++wnv3M4sLaVuzsiMVEq5CJWU13SrsJhpTac+qdgiSJ
	NeibAsW2L8VXngEi5E8ETInwfaWXD8eULnS+10+AGMGYbwsPXNnbliuE
X-Gm-Gg: AZFdTZcX5t0m4RfbCVEQ6armXQi9oSYRZ263EWUZKn6btKjAC/455wOM3zyZq5FpOhT
	t87fCxV5NOfQjnzmA8E3Vy94+ezBt5stkS4s9usA0HwR2JXqDu2Zoo9mvZCcmAbg+YS1p3hh92s
	ur/VM9kXU62x2M9Ypv8Ec0WWYXNBQQbD1lXA0lfYam280K23saTYUGd+PhJNDmL9DHahGixCKj+
	h03CrFhuM4qHHuXuMZtq6HkzfCQ0TpknUsHo5IJ5UGxwdPgsyronTeB0/y2fz1ed3lAZvvxO8cd
	j6xZnZ83oOPGn3BiG+jhTIlvw0KsCMFwNdMtFG8ul8jmFI/ugd89fZRnvFoByCjwom3dNfRemYH
	0ucXMd6Z2juVJZSPOO2KM4/kCyPZtK0maboJRHdd7fTXbcOZkkuIKp/Xa2uT3ScagRzJ0cmSIOQ
	KfjRu3KYAaJn9aSlecq9OqjoZSBbZ7OO4jW5FTdC2evlwhlZqlM0LKur6piY1GGGgQHYnd5gHhS
	5xTlWjTVL+77HPAfhtmRdnxgsYvvfq3ZZ5Oo6+QTfBZC6kG8tdfrxA3f497/KSwqvEoXzNf9TMV
	VjJb0B7K2it71HfnI1oSAFSyuVQp39MhD/m22fIhIm00/IIQ37vg3t73+1xZJpz8NmFdpQiZZhm
	u0BkH
X-Received: by 2002:a05:600c:4e15:b0:4bb:6814:738c with SMTP id 5b1f17b1804b1-4bc34d7c2a7mr72637075e9.22.1797190294149;
        Sun, 13 Dec 2026 11:31:34 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm133560905e9.4.2026.12.13.11.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:31:33 -0800 (PST)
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
	Alon Bar-Lev <alon.barlev@gmail.com>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org,
	Eli Gavril <eli.gavril@gmail.com>
Subject: [PATCH v2 2/4] hte: add CLOCK_REALTIME-correlated timestamp to hte_ts_data
Date: Sun, 13 Dec 2026 21:31:25 +0200
Message-ID: <20261213193127.2934478-3-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213193127.2934478-1-eli.gavril@gmail.com>
References: <20261213193127.2934478-1-eli.gavril@gmail.com>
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

HTE providers report timestamps only in their own counter's time, not in
CLOCK_REALTIME.

Add a realtime_ns member to struct hte_ts_data for the timestamp
correlated to CLOCK_REALTIME. A consumer requests it with the new
HTE_TS_REALTIME line flag, and the request fails with -EOPNOTSUPP unless
the provider lists the flag in the new supported_flags member of struct
hte_chip.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte.c   |  5 +++++
 include/linux/hte.h | 12 ++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/drivers/hte/hte.c b/drivers/hte/hte.c
index 0a11feaa7b8d..90918f9cdd71 100644
--- a/drivers/hte/hte.c
+++ b/drivers/hte/hte.c
@@ -377,6 +377,11 @@ static int __hte_req_ts(struct hte_ts_desc *desc, hte_ts_cb_t cb,
 		goto unlock;
 	}
 
+	if (desc->attr.flags & ~(HTE_EDGE_FLAGS | gdev->chip->supported_flags)) {
+		ret = -EOPNOTSUPP;
+		goto unlock;
+	}
+
 	ei->cb = cb;
 	ei->tcb = tcb;
 	if (tcb)
diff --git a/include/linux/hte.h b/include/linux/hte.h
index 1fcc293fb054..b2c396b9cb4c 100644
--- a/include/linux/hte.h
+++ b/include/linux/hte.h
@@ -16,14 +16,20 @@ struct of_phandle_args;
  * for example during request irq call.
  * @HTE_RISING_EDGE_TS: Rising edge.
  * @HTE_FALLING_EDGE_TS: Falling edge.
+ * @HTE_TS_REALTIME: Fill in &hte_ts_data.realtime_ns. The request fails with
+ * -EOPNOTSUPP if the provider does not set it in &hte_chip.supported_flags.
  *
  */
 enum hte_flag {
 	HTE_EDGE_NO_SETUP = 1U << 0,
 	HTE_RISING_EDGE_TS = 1U << 1,
 	HTE_FALLING_EDGE_TS = 1U << 2,
+	HTE_TS_REALTIME = 1U << 3,
 };
 
+#define HTE_EDGE_FLAGS \
+	(HTE_EDGE_NO_SETUP | HTE_RISING_EDGE_TS | HTE_FALLING_EDGE_TS)
+
 /**
  * enum hte_return - HTE subsystem return values used during callback.
  *
@@ -42,12 +48,16 @@ enum hte_return {
  *
  * @tsc: Timestamp value.
  * @seq: Sequence counter of the timestamps.
+ * @realtime_ns: Valid only if the consumer requested HTE_TS_REALTIME: the
+ * event time in CLOCK_REALTIME nanoseconds, or 0 if the provider could not
+ * correlate this event.
  * @raw_level: Level of the line at the timestamp if provider supports it,
  * -1 otherwise.
  */
 struct hte_ts_data {
 	u64 tsc;
 	u64 seq;
+	u64 realtime_ns;
 	int raw_level;
 };
 
@@ -157,6 +167,7 @@ struct hte_ops {
  * @xlate_plat: Same as above but for the consumers with no DT node.
  * @match_from_linedata: Match HTE device using the line_data.
  * @of_hte_n_cells: Number of cells used to form the HTE specifier.
+ * @supported_flags: The non-edge flags that the provider supports.
  * @gdev: HTE subsystem abstract device, internal to the HTE subsystem.
  * @data: chip specific private data.
  */
@@ -173,6 +184,7 @@ struct hte_chip {
 	bool (*match_from_linedata)(const struct hte_chip *chip,
 				    const struct hte_ts_desc *hdesc);
 	u8 of_hte_n_cells;
+	unsigned long supported_flags;
 
 	struct hte_device *gdev;
 	void *data;
-- 
2.43.0

