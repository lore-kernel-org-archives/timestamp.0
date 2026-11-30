Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048685;
	b=GE7yn0P8+G2DfHM8sQ8Aajdim22idhIZDAgNOyiRjIphVHbBR3edHgAVjAOUCFmOUxmL
	 L7P+TR2Mh6SYdHY6/aV6vDwUWvtKg7SkOTH6FvZ4r2PuuKQHj3+dLsitrEy6lZDMgz/fM
	 PIQuHiTAoIIzf/uW1lBjKal8LgeMR6yKHYmzeIFZ2GPSFijHXTfK04+uge9v9nXToWAY8
	 Gvf9E0RtrU4V+NtG5SIIC3pNxNbpBsdtQB5F3AaHuvmruBsY1vBLN8YwYe35z6ZEasmue
	 6g/ClES372mdro6q9i72EZKOffhsn8VI0liLaVNoBE8sN7uWHM8Hs8bLQFACCfS8QTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iQq88/AUtrOc9JQYSoIAY+whT+K4r0GKn6Zii5RMWNw=;
	b=jWMAhpBjtNfnh9K4rM2KuHG7Q4mJa/oKjP7tBrUCvET/dRBeVNuSLyBI5PEGt4gSZpSV
	 rEda8pFXnhQuHhgTf4Dg4SL9Z3iY4OyxfyoKX90MtX9/5DOLXxAQ+Jjka8eQclcq7wztc
	 mPGbol52Cnx8oSOIT1DiTIQS08TIGCRNjlCijU60F1TspwNLlrOgl2gsI2m3pC1j0H7HX
	 iKQ9WyPbN6K5vl7rMjvIya/dPKQ8O3G5T+pEhBmF9j03rGrCDaoQJ8aliCwJ/oWcXVlIy
	 0/i2+0MMW364BXNlBwjGtOMP22OwFgPqO9vQQkw5ASaFiUeu8peAVu7rkg5yEpPMG7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k+zZcfHt;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0951E606A327
	for <timestamp@lists.linux.dev>; Mon, 30 Nov 2026 14:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0951E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k+zZcfHt
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491971ac844so9164361f8f.2
        for <timestamp@lists.linux.dev>; Mon, 30 Nov 2026 06:24:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796048683; x=1796653483; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQq88/AUtrOc9JQYSoIAY+whT+K4r0GKn6Zii5RMWNw=;
        b=k+zZcfHt5/q4bncXUyNhD2IbVSVxXbXXyLtBuGDjZ9Sv2ieSxkvYRR6TzQZt7/JeO4
         QDH5hjiRA7mPqGGKEF/9eNPLP3FnyHN/0Jf3Wmq5/Q/aF2EHcZSusF9gEyKCkpr7CUyi
         w3tMiARSNS4PVkggby6Wtr5PliH/avCGYnv/go8Mfg1EXihrN0MxfehVEbw3jQ4o6WUG
         H3RBeJ8tmKv82FO5FS1iKdArpzDDammKcWDaBFjp2Oqari2UT5E271OaiQWV/HDdexZz
         cO/liKa/D5/WlXwFENjzUwK19OnmKr168sh03t7OgiCVuaG5MW579S92r8SiClHfGUI8
         YOxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048683; x=1796653483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQq88/AUtrOc9JQYSoIAY+whT+K4r0GKn6Zii5RMWNw=;
        b=nwxa55nymuxU+SNOZeeTl74gfWzoIAIzaeJs3AW1SDE8QMXRjrQXWO5BcJFHkSkT/2
         U9kcc3zFjp6Z1SkyS2r1vFRrkneSYos/8hBxCVlkkmoGBUT/aGuQDeBOOmsdmEwQkpFl
         LqOIDTuU51SnDHERTVitRiXEUQzp42M1wqQsSn7+Be7VedUEngqvVbHPzizjNFJTjRZU
         5oL+Hy5bp9aVrSMFSvxOVdHqbQfqNVIHOpwe+4Kt3spKTTcMjnmsLZvDuilxGh75wIBh
         wuK6N6iUS3rciGSwIRU/ThAWJtymkDi7cQto0g9kXnYoWXZ8G2tz8nS2KBHiBLEZs9Le
         Yckw==
X-Forwarded-Encrypted: i=1; AL+hErEXCj15VPiiPuoLU3ABi8tQCF2fKZOhH/mejtTT8dA4I0rRO0qbpncyYcMLy4pNpnU5X/nhAmGev+c=@lists.linux.dev
X-Gm-Message-State: APuU4Z9dy3PsNMVDCBXsLChHNHb4+k+DEJruxZ6axX6rKcNSHpPdMymp
	zT2Oq7q6b7GadcT4ghQI0HlSS7ZIfbkkGPv4p/3VwT2gggGXQpSof+CD
X-Gm-Gg: AZFdTZcZpc/As0CAV0ki1JKvZYjynub4bPLLNlGUzeIBhVbx+ZlKIlgoJLpX5oMlYqm
	OjYcqXWpM+X0YlSvyUBnzJlV8qghs4HRAr6GnyMBJBwxg586hjrsL+Ka6439n54Xl8gJCGrX5yD
	8U4B6Jm5AVEdl1PkfFzs044+O4LuEIeYjswSRyCzuyAfAno5wGuAzo9r1Yhpu5sV7NmCrbnmy7t
	hIMqfr5E2n8s1GNaj2JZwWojdi3t1uiqvoWTidehFvYjSz77CrZKyyTetJpC6D5iWM/UgYY5yg7
	HkyF0VN1n5KN/l0mFGUbVDabMytQ2k1McG9kCR80QsZu0sXqAapjU0bzi43RE95el6NLsnWpu/I
	tl0PslniBz95ixdvUDtrw3eUjgKxP1ZhhGrUtuIDp7A0RDROLDyHzptcfaTb1MSTfJb3bRSAw4F
	IhPCer4i5DQnY32hFDbqyr983nwriUPouhXwAAToWlTPrim1XYBJOko+YzLyND8jhQQTY9mmjb2
	+AWHt3WUB41Ad/3nxdXJ/nagbf3QhdHfTaQ1QphJFgW3GU/tfOgscYYSm6C0wqtlZ/ySuuFfsOc
	CLB9OaCWMQv96s4oGyqed32mXguyj6JHDCaHt1bX0Q==
X-Received: by 2002:a05:6000:4617:b0:48d:f464:6989 with SMTP id ffacd0b85a97d-4abb18cbe2cmr65427289f8f.27.1796048683381;
        Mon, 30 Nov 2026 06:24:43 -0800 (PST)
Received: from localhost.localdomain ([104.28.180.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm62407055f8f.56.2026.11.30.06.24.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:24:43 -0800 (PST)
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
Subject: [PATCH 2/3] hte: tegra194: correlate captured timestamps to CLOCK_REALTIME
Date: Mon, 30 Nov 2026 16:24:34 +0200
Message-ID: <20261130142435.1292201-3-eli.gavril@gmail.com>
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

The GTE timestamps with the arch counter, which also backs the
arm_arch_timer clocksource. Take one ktime_get_snapshot_id() per FIFO
entry and subtract the time since the captured edge to fill in
realtime_ns. A single snapshot gives the counter value and
CLOCK_REALTIME from the same read, so no gap between two reads biases
the result.

Leave realtime_ns 0 when the snapshot is invalid or the arch timer is
not the clocksource, as its cycles are then in other units.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte-tegra194.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
index dea5f9e79005..72ae7bbbb295 100644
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
@@ -722,6 +723,7 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 	u32 tsh, tsl, src, pv, cv, acv, slice, bit_index, line_id;
 	u64 tsc;
 	u8 tsc_ns_shift;
+	struct system_time_snapshot snap;
 	struct hte_ts_data el;
 
 	tsc_ns_shift = __builtin_ctz(gs->prov_data->tsc_clkrate_ns);
@@ -739,10 +741,18 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 		pv = tegra_hte_readl(gs, HTE_TEPCV);
 		cv = tegra_hte_readl(gs, HTE_TECCV);
 		acv = pv ^ cv;
+
+		el.tsc = tsc << tsc_ns_shift;
+		ktime_get_snapshot_id(CLOCK_REALTIME, &snap);
+		if (snap.valid && snap.cs_id == CSID_ARM_ARCH_COUNTER)
+			el.realtime_ns = ktime_to_ns(snap.systime) -
+				(((u64)snap.cycles << tsc_ns_shift) - el.tsc);
+		else
+			el.realtime_ns = 0;
+
 		while (acv) {
 			bit_index = __builtin_ctz(acv);
 			line_id = bit_index + (slice << 5);
-			el.tsc = tsc << tsc_ns_shift;
 			el.raw_level = tegra_hte_get_level(gs, line_id);
 			hte_push_ts_ns(gs->chip, line_id, &el);
 			acv &= ~BIT(bit_index);
-- 
2.43.0

