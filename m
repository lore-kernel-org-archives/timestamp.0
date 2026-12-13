Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190159;
	b=gBkwWsTxlOP8ZLvLrjsdc6bvNDhVWjyAyOz+qV1ooHqw+ZlMQAdw1WMnO8n4zA3z6OH2
	 DeYzeTYpjQQCIYG7HPOEFx1C+Yy/qvBudDb0RezX0IT4DoQsx9pFkzJf2cWay/rre+1yI
	 QXiu3QoOncnmfTMa1MRLEbVYblfCillChLCjtbSgEnW5ROZs4GrtzdNi3X8RsFIWO+Wmu
	 fBTzXdQ1Tzf09fQ1V9U0n4e4TLJYUMXNpLFh6ci0FI7cECjJtCiablOGH6N8ZJ6cF0WWS
	 E/QjVCHAYMqV7/eGY50w1I2BFC+eyjC2BNJ5HYMkXTD3WUFa7a8zLTSIWMEbfKj6JJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JTaVSLY74zwelFzJHOUehIB8ApoQjNRdS0QwNrIdpl8=;
	b=Lj3U0LAEsgFSt1S5godE/OxCN7IEvgiU2TKIXuqISgfPPrUqf1V5KEkPhIjkfn68Jnoa
	 I/TkJ/sn8fAaysaj+/WTbfTQIObWuuVZirPChf39HrPvwr8XMHMm+njfhRicioK40xP0U
	 FiVQQO3SN5bMZwyeDIKdgtAuNdoxuot2VlmHOv2KdmUpH5a2AnlFvnx/QzzJHpmEiyDrI
	 OnQOD3RsvXhRNG293Anx1JrC4DZZYUyXwdNG3iLn5DolaIxeAdjSoW3oP5c136NBXnlUS
	 n/eZ9sxRP/fGCMgcagIE3g8qQmodQWdI0FemxrH36S/bWO80Z+M5YZIq//R31UqF3eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZyhVpnq;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E4E606A32C
	for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 19:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E4E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZyhVpnq
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1987169f8f.2
        for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 11:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190157; x=1797794957; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JTaVSLY74zwelFzJHOUehIB8ApoQjNRdS0QwNrIdpl8=;
        b=MZyhVpnqt1fg7hisCYOlDlrQkyxb96r7njLowzmSgQu/WO16UPM6O4VL7yxfTKvJNt
         ytMZpl+Yo8IzG/tN3ZMCJcCPH1i+LSzWimG330w9PJIX9+T+OHipY6YdZA8fjcZzQuey
         ytwf0YXrzH/nDPaWJwhZtW9Y2BA6cpBsMvIBz8MyrmWE7evBzDYjp7YF3XKbsM6HsPYU
         NPFOfNnoNxTvHj34aemNJWwDMnygxmwNsHIXN7/M434bn82a2noXCxmj5kqohHRcXvir
         dzynX79gvt7YYZISutXf0xssVdHF8rjvoS49zy12+5MbHPSe0puRou083PJegnoSRfd8
         JyAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190157; x=1797794957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JTaVSLY74zwelFzJHOUehIB8ApoQjNRdS0QwNrIdpl8=;
        b=mMXJpwBX1uTt0ecUtVRc+NWgu7lB7gCffi0qLASQGnFcKFmA8NebxpX01ezy+9/mQO
         KMRJQuOpPSPBXqpJB7BaegFOkyl6C2fOrLalmZZ20jYYfirlLSfpvFfWJ8QC4363QubQ
         tNSndbvKeX5jCS+HMYiD2Vxgvl0/CNttgwBHKhxTO7He4TB8Ps/ITRhH2T7kxTqOt2KJ
         bO5BY3jMOvRFyw2u2yIGFKjnLENQgMKr1vvZ5SB95UZTPWvMZlqCrXAwjJK9KgZzOOjP
         Irea74YOB5izGRdgZywSA/4IHiSse929pLK+v+Eh0QukbyCONQHW9ZrlsmlBTYZjPIrx
         dbMg==
X-Forwarded-Encrypted: i=1; AL+hErGoIeKhJHnUFEfZtrWUWN+qk8HlrnWhrFeQOce6ymgURMyLocqE4Psvv11lZhYWEoEUuu0dIz0hzNY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHdMGExsakAchAgSPFcdluU6tW8XE5GuJ1l4mn7Uoh5JAQbgsMZ
	4iiGlLkVwV002yTFw+k7jMYmt+k/0OdIiNtVukhEXcu5cYIwZpI1lIF7
X-Gm-Gg: AZFdTZf+r54ec4hMKe7BC9/30iunxqZOXnqU0X/+t8h/1S3VtS0oV7+VxETPyfgm56M
	U3+amQ5JDisEkGfT9SGY6ev3s3jJbGwcFO3FLVECoQSpWcouoJtj+8yLkZKHRi7KUI7TbbWlcjY
	ePRFtKsS6dtmpv5a6+DjLvG9ZRpC8ef5mr8FAR+driEEfpHQSRW0i03NoK9rrzVKaJARGxwyk3u
	aAnCjd3aDINjcduqAs1cwcTu2qMw6CuBvHuXffK/g85ngtSqS0NxEkonJse342BK1Olo6wDoSzB
	GHYExUXqKXhe8fr7fxHuT+8QOVnIYmTyrxY+1MdM7q4zD0SLwiGz9uJuKCbLncQZxt/fcMOd59y
	uSnVWlAnYdRZ3Osv4XMCum7JEQ2m1pl8wTKCdblv5bXx3xrpHvxG3cl+lGbI/hWxuEGYAC9gaWt
	s1OTM6QKgSWf1lJ2A3Ugl4pxSX8fkNRnEpRvPWPUAxh5WqQDTMNyG521VXrsPyk/NasALvYLY1z
	CSJf5Ox7OFQrErp5Tfxsf4mkzDROwvK7i6n3DYvMqHxTXy6gds4fFVmHRobAQ/OC+Hb/jcyxHLK
	6btuP+BjOjo4403GgMHbnEzfCI7U6x4S1T01mCSsMkEN3djNFeH5zIcm2NWwadhc5wlIrcsJdqz
	r3yOh
X-Received: by 2002:a05:6000:1aca:b0:4b7:6ea2:54be with SMTP id ffacd0b85a97d-4e558334689mr7521882f8f.14.1797190157099;
        Sun, 13 Dec 2026 11:29:17 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:16 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Kent Gibson <warthog618@gmail.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Josh Lafleur <josh.lafleur@outlook.com>,
	Alon Bar-Lev <alon.barlev@gmail.com>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	Eli Gavril <eli.gavril@gmail.com>
Subject: [PATCH 2/6] hte: stop delivering timestamps before releasing a line
Date: Sun, 13 Dec 2026 21:29:06 +0200
Message-ID: <20261213192910.2934104-3-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213192910.2934104-1-eli.gavril@gmail.com>
References: <20261213192910.2934104-1-eli.gavril@gmail.com>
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

hte_ts_put() asks the provider to release the line before it stops
delivering the line's timestamps, so the consumer can still be called
during the release and after it:

- A timestamp captured during the release can be delivered. On Tegra,
  disabling timestamping on a GPIO line can capture one, and the
  consumer sees an edge that never happened.
- If the release fails, the line stays registered and keeps calling
  the consumer, which has freed its data. This happens when the GPIO
  controller is unbound while a gpiolib-cdev request is open.
- The secondary callback's work is flushed before deliveries stop,
  and only if HTE_TS_QUEUE_WK is set, but the bit can be clear while
  the work is queued. The work can then race with the clearing of
  its callback and data, or still be queued when the next request
  reinitializes it; either can crash the kernel.

Stop delivering timestamps, then flush the secondary callback's work
whether or not HTE_TS_QUEUE_WK is set, and only then release the line.

Fixes: 31ab09b42188 ("drivers: Add hardware timestamp engine (HTE) subsystem")
Reported-by: Josh Lafleur <josh.lafleur@outlook.com>
Closes: https://lore.kernel.org/r/20260930-hte-crash-v1-1-baf61530800a@outlook.com
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/hte/hte.c b/drivers/hte/hte.c
index a42350348213..91ad2492d8c8 100644
--- a/drivers/hte/hte.c
+++ b/drivers/hte/hte.c
@@ -190,6 +190,18 @@ int hte_ts_put(struct hte_ts_desc *desc)
 		goto mod_put;
 	}
 
+	/*
+	 * The release itself can produce a timestamp. The consumer can free
+	 * its data when this returns, even if the release fails. So stop
+	 * deliveries and wait for the callback work first.
+	 */
+	spin_lock_irqsave(&ei->slock, flag);
+	clear_bit(HTE_TS_REGISTERED, &ei->flags);
+	spin_unlock_irqrestore(&ei->slock, flag);
+
+	if (ei->tcb)
+		flush_work(&ei->cb_work);
+
 	ret = gdev->chip->ops->release(gdev->chip, desc, ei->xlated_id);
 	if (ret) {
 		dev_err(gdev->sdev, "id: %d free failed\n",
@@ -205,12 +217,6 @@ int hte_ts_put(struct hte_ts_desc *desc)
 
 	spin_lock_irqsave(&ei->slock, flag);
 
-	if (test_bit(HTE_TS_QUEUE_WK, &ei->flags)) {
-		spin_unlock_irqrestore(&ei->slock, flag);
-		flush_work(&ei->cb_work);
-		spin_lock_irqsave(&ei->slock, flag);
-	}
-
 	atomic_dec(&gdev->ts_req);
 	atomic_set(&ei->dropped_ts, 0);
 
-- 
2.43.0

