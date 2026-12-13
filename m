Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190298;
	b=RLGVD2a3SmkPtOVAztKT7qVzmf77QS80ZeH9LSNkn6xFKSXGDiS1zmJ/jAsOipX9bbg+
	 pW/wBhcWbczGPvEyRWiFZR7FxwEfJa+ME2CYuIjVhPrn68DHSvewkGNMYPorTRVYbUu4Z
	 j9y8yNuHHnKW3Y+rB6JSaFyVbxMAR/t2DyY9LMCbzlgw5ggp0aAXXDCTt0CaM7qD0nb4I
	 1qYJSOsxKHwvTDSDADLsHA3IUsqt/c1iH25/soisOogVtNj/dJuCGB4sOxyYHSHUx0XLT
	 nV/Pk6FmvQ+/fstfTuN22dVWHvJ6mL8qDD9lGcd0Pxl3cVCPDd7PqEvi71bz+qeaJjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yqogdrfwaHhI7FdAAWCP7Qa9S/vMNdLt2CmGLSJxUxg=;
	b=c+VYZQHGCuiRlATRLK65snD4PxKYxD9tBjGuuZRlROr0FF/+vHAJsj9a/FClcEvOmV9y
	 TvP+qJNpnOGE/s9Ly+EKbTapTurttmFn9BzNdYE9sdVnkhKS7/HQkywRF6o0ATG17V1aw
	 8OYHlQpTBOvOyuHqWHNG1ujvGIEh545jci8NJkYpj9Y/11ShC1A4kJmtGl2T4/miPQf79
	 HXCCUxhHwb4TL4XdMFvpaQRc/I0xUMzZlrdtHfoUi6+FoRI1gCw/+LgcHSj13XZtG9LPc
	 rQsVtqAtVxQ+x0WoWXhdbNXRiPa+J2EvZVzOgHnE4sLqA/P8+6qClVMfBXvnmL68E0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHK9xEnO;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30BC606A31D
	for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 19:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B30BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHK9xEnO
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so6184275e9.0
        for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 11:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190296; x=1797795096; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yqogdrfwaHhI7FdAAWCP7Qa9S/vMNdLt2CmGLSJxUxg=;
        b=tHK9xEnO3YEL7fcDdYbPIEx4fpWv/1QCi8pskHwXYtV42h/BjhRUXx90DaTSQ7HbFF
         0s7AplSIxdkwuisZ3MSRn5zJ3q+kozQaUnP1BlSkrOK5R9prG6kMkhH6PI1rFm9KC2lW
         bRlp5d4KBpnZUG2d4oYs0UbgpT9tpLP4HTKFR2L1/7adZSI2d9J0Hhd9F6eB2jGWPQK5
         NnmXywGCGHfCRf+tCK7D2kYk0csrAKZXSHnuURgztZ0KMEj2GYkgSq3qUfj9AyWAkgtj
         yS2ZZvdagm2m2jePjMtTV2fU/kpLlwB+qd8F3nfS+4Z8TNPlMOcEipwMvsH5qmegzAXy
         CEnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190296; x=1797795096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yqogdrfwaHhI7FdAAWCP7Qa9S/vMNdLt2CmGLSJxUxg=;
        b=fGFB/m2pjB9kou0v5gaILqROKqlBKI5MPSOfSew248tBDV3dziV892+mABPSSOrU2J
         7G5JhcUK0jnAYK6gKpidRnoKAWRZDCQYsLQgeOaAFMWROa4BPNaxUhmAoLxhf1CN8YrK
         JJgQNT26Mb6uFxkDMBi3eX4h6e67mrwGWiZvzIfBWBXq96bo4n4Tye4tSzIuUD2rwvbC
         NSIBW7qJt8iKoMJjQ3iq0yLbGF3BVj/3eNwYZuR/xw8/RyYvr7Sc9FJf2mmlvmR8bGnS
         lhP0Xu3mqAZyQXlU7m14A/t0AHEhIbqJ/nBkhC6v5ZB0Jwe9nhQOy+zbJOQf/X3wf94N
         Wzkw==
X-Forwarded-Encrypted: i=1; AL+hErG8ZOJVlqrIcBHUorDnnlMzTawAO76uBWlq0pm7Zb7h3ksnyywhUn1wcgw2yHPBtzyi7+/aFzURHMw=@lists.linux.dev
X-Gm-Message-State: APuU4Z90T2uZ8hlGKhugUuYUHwSefYZauXLKo5tiSi8Y0l1JGmmAPrYx
	yxfFjYxynAmP2gJPgan1kx8/M7YgN+8tq4YPk/4OJvNtbz9bWpLrl2t0
X-Gm-Gg: AZFdTZcBvCkSFwqGXxgYKl9fbvxn117v0Cs0i0aoL6A4kR6y7Y7daJQC9+IELw898Oa
	gj8ZTEGynbaH2ioxPaAuHUBoWLazxdx1zz8DIKVHa7kNC5ocGHxhq5QALeLiSP9Zu6D0wF6nl6t
	u8Ym35uc9aYXrtmqlzsfvpTdw6SPMzlD0PwawBNwB+ubi6Hw2h80/bW0SkIE6F1UwQUFCywcZZp
	+7ifgDpLr7/u4MPGNtU/ebbgX2UrPJE1NaQJ8toU+P1/K1sbNJ6JggsNV+NgNywvdTs4tnmXggI
	mSUk9YYxiDnUsdRSSBNpVkhGQlF2huoBoaqgj07EB4xZfFiXcOz3K1CDKmowbbseGd4odNO5NeU
	L7qu1ljccK6w50J5GsYbALwVzDBeTrPSfCuCCivUArhiHsMAHeBW3WPBq5GkkVxVSkhcUyd2dIU
	HhgAEcWV6D2PJGlva6hgYsHlUyPSuCZFG+YHLFlv0pZm7nui2n5arisDFKtdKt2OLI3KdS4KJuk
	W8gphh/WN3zAKFWG/CBhLVknk/pLlWyIVoIwl2l6bb9KvOcqjmO7wEzxZYKcjvZZYxXuvRIhedi
	NEkK8jOb2NWlnLjupaQysYcomyHMjQ/ZWsK79y1fDg58eMr+TEJRYGNw3x+kFaexxiFrBHsu5Hi
	B+Tth
X-Received: by 2002:a05:600c:e554:b0:4bd:8348:62c0 with SMTP id 5b1f17b1804b1-4bd83486547mr5490425e9.25.1797190296119;
        Sun, 13 Dec 2026 11:31:36 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm133560905e9.4.2026.12.13.11.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:31:35 -0800 (PST)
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
Subject: [PATCH v2 3/4] hte: tegra194: correlate captured timestamps to CLOCK_REALTIME
Date: Sun, 13 Dec 2026 21:31:26 +0200
Message-ID: <20261213193127.2934478-4-eli.gavril@gmail.com>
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

The GTE timestamps edges in system counter time only, not in
CLOCK_REALTIME.

For lines that request HTE_TS_REALTIME, take a CLOCK_REALTIME snapshot
in the GTE interrupt and subtract the time since the edge to fill in
realtime_ns.

This needs the arch_sys_counter clocksource, which reads the same
counter as the GTE. Without it the request fails with -EOPNOTSUPP, and
an open request gets realtime_ns 0 while another clocksource is in use.
Only the GPIO GTE supports the flag.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 Documentation/driver-api/hte/tegra-hte.rst |  7 ++++++
 drivers/hte/hte-tegra194.c                 | 28 ++++++++++++++++++++--
 2 files changed, 33 insertions(+), 2 deletions(-)

diff --git a/Documentation/driver-api/hte/tegra-hte.rst b/Documentation/driver-api/hte/tegra-hte.rst
index 85e654772782..9b9afb1fd9f2 100644
--- a/Documentation/driver-api/hte/tegra-hte.rst
+++ b/Documentation/driver-api/hte/tegra-hte.rst
@@ -31,6 +31,13 @@ For userspace consumers, GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE flag must be
 specified during IOCTL calls. Refer to ``tools/gpio/gpio-event-mon.c``, which
 returns the timestamp in nanoseconds.
 
+A consumer can also request HTE_TS_REALTIME to get each timestamp converted
+to CLOCK_REALTIME in hte_ts_data.realtime_ns. The conversion requires the
+current kernel clocksource to be arch_sys_counter, because it counts the same
+TSC that the GTE uses for its timestamps. If another clocksource is in use,
+the request fails with -EOPNOTSUPP. If the clocksource changes after the
+request, realtime_ns is 0.
+
 LIC (Legacy Interrupt Controller) IRQ GTE
 -----------------------------------------
 
diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
index a2d17590400f..8a6b917fb7e1 100644
--- a/drivers/hte/hte-tegra194.c
+++ b/drivers/hte/hte-tegra194.c
@@ -14,6 +14,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/hte.h>
+#include <linux/timekeeping.h>
 #include <linux/uaccess.h>
 #include <linux/gpio/driver.h>
 #include <linux/gpio/consumer.h>
@@ -653,6 +654,13 @@ static int tegra_hte_disable(struct hte_chip *chip, u32 line_id)
 	return tegra_hte_en_dis_common(chip, line_id, false);
 }
 
+/* Usable only while the clocksource is the counter the GTE timestamps with. */
+static bool tegra_hte_snapshot(struct system_time_snapshot *snap)
+{
+	ktime_get_snapshot_id(CLOCK_REALTIME, snap);
+	return snap->valid && snap->cs_id == CSID_ARM_ARCH_COUNTER;
+}
+
 static int tegra_hte_request(struct hte_chip *chip, struct hte_ts_desc *desc,
 			     u32 line_id)
 {
@@ -667,11 +675,17 @@ static int tegra_hte_request(struct hte_chip *chip, struct hte_ts_desc *desc,
 	attr = &desc->attr;
 
 	if (gs->prov_data->type == HTE_TEGRA_TYPE_GPIO) {
+		struct system_time_snapshot snap;
+
 		if (!attr->line_data)
 			return -EINVAL;
 
+		if ((attr->flags & HTE_TS_REALTIME) && !tegra_hte_snapshot(&snap))
+			return -EOPNOTSUPP;
+
+		/* the GPIO driver takes only edge flags */
 		ret = gpiod_enable_hw_timestamp_ns(attr->line_data,
-						   attr->flags);
+						   attr->flags & HTE_EDGE_FLAGS);
 		if (ret)
 			return ret;
 
@@ -705,7 +719,8 @@ static int tegra_hte_release(struct hte_chip *chip, struct hte_ts_desc *desc,
 	if (gs->prov_data->type == HTE_TEGRA_TYPE_GPIO) {
 		/* capture has stopped: forget the line even if this fails */
 		gpiod_disable_hw_timestamp_ns(attr->line_data,
-					      gs->line_data[line_id].flags);
+					      gs->line_data[line_id].flags &
+					      HTE_EDGE_FLAGS);
 		gs->line_data[line_id].data = NULL;
 		gs->line_data[line_id].flags = 0;
 	}
@@ -745,6 +760,7 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 	u32 tsh, tsl, src, pv, cv, acv, slice, bit_index, line_id;
 	u64 tsc;
 	u8 tsc_ns_shift;
+	struct system_time_snapshot snap;
 	struct hte_ts_data el;
 
 	tsc_ns_shift = __builtin_ctz(gs->prov_data->tsc_clkrate_ns);
@@ -771,6 +787,12 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 				continue;
 			el.tsc = tsc << tsc_ns_shift;
 			el.raw_level = tegra_hte_get_level(gs, line_id);
+			el.realtime_ns = 0;
+			if (gs->line_data &&
+			    (gs->line_data[line_id].flags & HTE_TS_REALTIME) &&
+			    tegra_hte_snapshot(&snap))
+				el.realtime_ns = ktime_to_ns(snap.systime) -
+					((snap.cycles << tsc_ns_shift) - el.tsc);
 			hte_push_ts_ns(gs->chip, line_id, &el);
 		}
 		tegra_hte_writel(gs, HTE_TECMD, HTE_TECMD_CMD_POP);
@@ -899,6 +921,8 @@ static int tegra_hte_probe(struct platform_device *pdev)
 		if (!hte_dev->line_data)
 			return -ENOMEM;
 
+		gc->supported_flags = HTE_TS_REALTIME;
+
 		gc->match_from_linedata = tegra_hte_match_from_linedata;
 
 		if (of_device_is_compatible(dev->of_node,
-- 
2.43.0

