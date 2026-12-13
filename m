Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190163;
	b=4xGL70GnOm1A0XsJEum2WUcI+Ong9uwRWoU00xPSyVsz2IDdXDNiZkYzcP/07aenf7L1
	 q08eUdNl6ENLCPC7wKnIfC83wYah1TcWIMEvwXn8kNcNdFJN4w8gGlr5Hnz7nZbeeuPPH
	 PrS7+FHMWj+0lWA5SqcVjxlUeTZoVX9UKEreM84DMIyFVM0NR9SS95tSfrMrObymv7gHy
	 skpdB0RVVB5rxjAbPAT1rT0qdG7sbIgNcmBO3jf0wpc2COkJjTsFT19aJfDyyP+/tr4LB
	 l62rptVmn76kb4pGydqMKyP9L8nLvc8hdwtliMbWMuk+gwKqO+c5nsIQkfgGkfJ3hqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lbVASZAWACG7tc58QBWWr9X0hOFP3SRMiKvz5q6PuBg=;
	b=Ya5dBnLXraxYauOJsnTz3EuiCUDAxj1ZvDtZjzY9en54j9iVV9Nnq8J2Hr0JwLn8NcFX
	 HlPfsQS2GlhkRADPpVg9Qq/t5RYigdamtlJi8fTPdNIxrBGuRS0TU6YOBu53v0cusOY2z
	 g/DRdAiJy8Hj1M1QoTRXbN0n7Kce/H7E3JsqotTGo2XEMF+srePJ5RueIMcYzTnBCSCRe
	 F7aF429YDm2sEgRKwrj+vL08ARD+lVdMo4gUTiCghDrWq6lyzZCo4PrTE2eYUFmxpy98R
	 +9gpHTTNzQRXoNqUYqd0VJ95F62w8yQ4X9oUuvxnq4lmJO4AMdvyZ7REQRaKZIam9OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l2O1/K0q";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F06606A31D
	for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 19:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2O1/K0q
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so11207905e9.1
        for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 11:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190162; x=1797794962; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lbVASZAWACG7tc58QBWWr9X0hOFP3SRMiKvz5q6PuBg=;
        b=l2O1/K0qCReAFEKcKgOrigNkzWrS4517EmOxtLt2B9z8COmC8dytMbqDc0IcsO0M7s
         DljeHjTORSjLdAf259SZ9q6S6hTwzSn0ZXRF8R4Sxn2BajjYOJcqMIVLpe1KJb8NnIqG
         bnAr2AysarxBt98FV752/Neof1U3CQoIvYKAZd71Ov/6UuENTlqk2o/jpuE2Nk3xXkDU
         EfdFMDagthfD9JS2cAXricf6SYvrFSIhsJEETSfsN+mA+DWBVf6xxIW29VEX6XqxpMS7
         dn7YfvaeM7sh2jsTG3NCvX0jvpSg69HiKFudwsK+59QrXDVkeFGftKnBINhWDUqbkD3l
         58TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190162; x=1797794962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lbVASZAWACG7tc58QBWWr9X0hOFP3SRMiKvz5q6PuBg=;
        b=BjCCMm0uBy0qm53txNfTB5MYuIysdrTDSZUt7SDQkTIVMWdVdMzZF62pmb2gD5nS82
         Gbk7/mA/ntb0S65Lmme3F0OM/dCtCdrOt4nCd7FdAngrMZDr3vdqKLiqfwuCy4K0tnUs
         EniHw0SODsPwIMBDfIPZMn6mgi36iXyf7HdzEgaiyInvo4YSzbCrRRA5XN/RCdgzBMMp
         9vLLr/1HpKYIUx7RjH8ggfmYEpdUMShSYKJgLNBNmla7lqUFpIiTMyIVYe4Ux7Ae8XI5
         9ZEhqL4YxX3rT/hivCyVvPmmAjPBhnbf/Eo1q7FhGkC+H7Y6i7ZnbyaDD5AXSzRnFKfI
         c2kA==
X-Forwarded-Encrypted: i=1; AL+hErFy2Pzuat3E5scPzyELBzw3hsVTunne2I7GZ59N3Ew4+Q2RkbH8V0IuexR3+fDLrUtBvUK6xoAnbkQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z+6NafuaTm9kYoWbPokZRYVLY8yA+6iT35VtOrmw8EWgOPxgrey
	g0jy54tucna9doSWTQj2EG1TFB4DtMdQIHhdXectWkxM3lSZ0S4PWQ+Q
X-Gm-Gg: AZFdTZc0OprJCjkHYUNUyKmXEZROWkPmTiFeKHD8pa1VGSaS+AemltqdVbK+DZbqZ45
	SgLK//14mP1T39WhlFESCSLWk7FCpO4fROYgc1UGqMvGvEkHJEc0m/xruI9lwLeuLz65reMQwDj
	73lelCruDvU5WPT7yHOLHuNOSDaKbOqBP9Q1hgofd71fvui4CyLxItOHGSTHGT6+y5poILvKuZ9
	yHh5fRnxr+JpxBKW8yq+QAXt7qiqEbTy2MsDYgZvJafr28jwDC+QzW0TNCBmG23coLT+GUul0jU
	twfuTDbq+kfRdt4LSzGldfPTiT6c3zZ4/ErodcXGAnF8kGiUdkDAfZF2pxMeCo6Px4V3e7Qs5T0
	tnV5awJQiC+MKuljktIYYSAlCHitaDW6tkujYS1oJ70NNvWQcN4Z99/3yHvEom86/4CSPU1w9a0
	jC38jAhgOBu39bGDrlhVk7NPi8AVo3L7rkZDAICByN/tLQZdNvrBtfVUj8nKpc+RssXHqQpU2sN
	WKu1d38hmuynu9HN2B/3ixciBCY9kLvZl1cMARSox1e2T9Zdkhd+AY0P6hxP6IFGEQSUxgT4+H1
	PGRUAUiC/Zgxv/FAHQ0GGquWu3C3IKfCT9oyUfeqo2ZLbAPzUBlvYT70RGO0baHWKk9Q+hO8Gey
	zeE37
X-Received: by 2002:a05:600c:4f16:b0:4bc:1b81:ef5d with SMTP id 5b1f17b1804b1-4bc35079073mr93440225e9.31.1797190161982;
        Sun, 13 Dec 2026 11:29:21 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:21 -0800 (PST)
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
Subject: [PATCH 5/6] gpio: tegra186: clear the trigger bits before enabling timestamping
Date: Sun, 13 Dec 2026 21:29:09 +0200
Message-ID: <20261213192910.2934104-6-eli.gavril@gmail.com>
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

tegra186_gpio_en_hw_ts() adds its trigger type and level bits to the
line's configuration without clearing the ones already there. Freeing
an interrupt masks it but leaves its trigger bits in place. If the line
earlier had an interrupt on both edges, for example, later requests for
rising-edge timestamps also get falling edges.

Clear them first, as tegra186_irq_set_type() does. A request that
selects neither edge leaves the trigger bits untouched, since they
may belong to an interrupt on the line.

Fixes: 10e4afd6cc4b ("gpio: tegra186: Add HTE support")
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/gpio/gpio-tegra186.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpio/gpio-tegra186.c b/drivers/gpio/gpio-tegra186.c
index 6ee18b150b5c..1c005bd738ac 100644
--- a/drivers/gpio/gpio-tegra186.c
+++ b/drivers/gpio/gpio-tegra186.c
@@ -345,6 +345,11 @@ static int tegra186_gpio_en_hw_ts(struct gpio_chip *gc, u32 offset,
 		return -EINVAL;
 
 	value = readl(base + TEGRA186_GPIO_ENABLE_CONFIG);
+	/* neither edge: the trigger bits may belong to an IRQ on the line */
+	if (flags & (HTE_RISING_EDGE_TS | HTE_FALLING_EDGE_TS)) {
+		value &= ~TEGRA186_GPIO_ENABLE_CONFIG_TRIGGER_TYPE_MASK;
+		value &= ~TEGRA186_GPIO_ENABLE_CONFIG_TRIGGER_LEVEL;
+	}
 	value |= TEGRA186_GPIO_ENABLE_CONFIG_TIMESTAMP_FUNC;
 
 	if (flags == HTE_BOTH_EDGES) {
-- 
2.43.0

