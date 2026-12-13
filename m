Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190165;
	b=qmC26+mVshOmOEo0SXot5sZq+C337GaLosk8SReUPxy13EtGEsBa9Xh2zhcjyKo0ESmZ
	 iAoX3oDmdgoIKOOHjrjdOHiQHMaGKCFWtCSGupDBgmuRfMuTGCOwt5X4a0MoktUjIdUss
	 r6FWxiaNSCWjC3A9432Zc1bVj/dhxRdxc4+CczlpKrxUXPcZS4qlvTPTZQHUB8/TwQ9XB
	 0tijTIdh742B8NFo1hgpk5Jx7MvolGXSuDkm2/lkru1LAoIC6n84RYuMHOsN70TEGdycy
	 P4UjU8Gs9JBkuh8K042mHN2Nkqg2Vcgn7reGE4lsi8GgPho+v/T7dkIWIHrI5U4YFcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9gWJkEvrKop9zgEA4lqOAoLfE/tpK50w/9ANgi4n0jE=;
	b=VUSH4JdzZEJhtsNap4/2yamjIiNlaQyEzanwRJaSR52O7nzOBZfVDn36Nip9ABIJ5cLG
	 /weI+QcUxouuqS+QKmRL4Z+aARq32R5L11k4dHKxIpUpcsy+HtQ4xSCMXWv8EZ6QOwkcd
	 +oaJAcr5NU/rXRgdKzauq0SiAm9S1fAzzrE6eBeqXACq1TvITj3y1UrfCPVwrqP8fVQWo
	 l6YVcZyk8WE0HbkiySzfOgw6FR/w0FIGHaCCg/95vvRUEdTjnx3RV83Qh3z382+GJxpw3
	 4ML7btlA8fIJ79ADWmXufvxBH09c1ilat2uEjjdAYOxODEUFTYC3BucFMPnneaTxnMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upY0wV8z;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403B6606A329
	for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 19:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403B6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upY0wV8z
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so20267135e9.3
        for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 11:29:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190164; x=1797794964; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9gWJkEvrKop9zgEA4lqOAoLfE/tpK50w/9ANgi4n0jE=;
        b=upY0wV8zX5KMbVBGwNescvRXAlvvCJwl3riq7p7IcbgZbatqJbflulf660dPQ6yUAG
         WKIeToMEV424Hh24YjaV5NXNrDQkxdLCT/HzejyXMDtVZvl2dbdhvPm38KzF61pznEyF
         1kJukEkp5g+Q9LUS7fs9Nlbnx67WvphdyqQW0AQ0ibhj/zSA3N22rK3kW3jtjs13W37j
         SwNKLQ8Mdn32ZpnSvNeiBx1QiOl4p5AtATu95DZV4TFQMg6pPQLNd0tTXIDn+FVcutup
         QOFym0+N1CcND1CCL440fkX5qqkwM5x38t21+rhbtIUcRlkJV2DiaIuDYVmKxLVzTegJ
         oULg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190164; x=1797794964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9gWJkEvrKop9zgEA4lqOAoLfE/tpK50w/9ANgi4n0jE=;
        b=AQVFZr5Mrryq+ZlzRyKgalMOMHo/jPHEgki9k8R0kCYm4U2385LROifFLnnz6fVd4H
         0d0MtvpLy23hq6j+xZ0p+WpEzFNMblgEwm+PcaTttAh6MDpVVL308bGgKspxTgO5CWYP
         Rm0zzqlaBPBms68Utvwjh9buKQ7DcF48eJtUSWJNZYYW9DBgFaPn2moGQn+COPFLWKTF
         2Ys/Z5McCs4pYp146ouUPDkwrlHNwm/9/mZTXtHoiFUWnIs01TYnPoT+amI2msx8per+
         9fUkYzQmgMBSYkdVmPwbVF7WKtvzDrSbDTMelCGm3ZuAkauqR97Jr7eSM0jRr3ZT62JV
         VooA==
X-Forwarded-Encrypted: i=1; AL+hErH9P744W6dJdgj81p6U5QJeWrZ0BsOFF2/8klLzp92ueGDLr7VHw8wSCyu6qSQhl11Y3glDgtkfqM0=@lists.linux.dev
X-Gm-Message-State: APuU4Z+vbNdmAjfxF1Va9RCkEL3ysQlOFeIMQw8mMu+0lCjPNZXjtBdh
	y0LqZWiZcfJkOm0bAoJ1Ro/j8TWgh64fGTFGJ/W4bgAeUnxRp6AOZIH/
X-Gm-Gg: AZFdTZeRwXdssHpdZ1Os2/9kuz92y+LeFgg0qnVeUivxCeQhD+56ag1UjisfiHPRwCc
	Zp64ERH//ltK+qk0LACCk/rp3UcMPoRij17UvHUUYGTgCsxXtO8abwtnNEanY/ThtLhyQ3OFFLZ
	pN3TUfz613tplGg7DfBO+PklDy2zKSF7NGSX1S9JWOvL2jbhExnfwbLbtg0Zlu2cv5zk6LPVYfZ
	1vCh9uXYstVOTgX4PrP+2kjD2whabhN2oafnTmvP3HUdd0VADeI2vfl+mWOI6djEqwxCk31SCuO
	DJGsVnRvhFJaSoVA7RSJs531GcXkjvhqw5HvXn/LFXjmseoP8//Odg84mSUV6gfvd8aUOfSuH92
	MhFr6O/iEHuweROxCEfgAE4I66bNeEbBUEnXdwyUcb7zvGUPpmDAWyL6lGcEi7T9g6RycgfHMZ9
	myGHOSjj2U+774ZzoMQQH0Q/IWaI3hwGopDOeGR/eqEFWQ8A+YbFCtjq4940cnVlp7RcUKfFDDq
	oMUMNVQt4+kG7n6PvcQ1TLHKuVGXECoA1ouPF5dqCSGukz95Ev+wnWrQ7tVd4YLc/jDoJziSakR
	3G9ZWt5XXINmSSBINpYMfN96lqcpGzDGXHUhyLsX8xoYwsV7QeKfpsfya8y0cpU0Tc9mQGGjdRZ
	q49tP
X-Received: by 2002:a05:600c:8283:b0:4bc:8888:bef2 with SMTP id 5b1f17b1804b1-4bc88d50b0dmr44512575e9.30.1797190163670;
        Sun, 13 Dec 2026 11:29:23 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:23 -0800 (PST)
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
Subject: [PATCH 6/6] hte: tegra194: stop GTE capture before disabling GPIO timestamping
Date: Sun, 13 Dec 2026 21:29:10 +0200
Message-ID: <20261213192910.2934104-7-eli.gavril@gmail.com>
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

tegra_hte_release() disables the GPIO's timestamping first and returns
early if that fails, as it does once the GPIO controller has been
unbound. The line then stays enabled in the GTE, which keeps
interrupting for its edges.

Stop the capture in the GTE first, then disable the GPIO's
timestamping. Forget the line and return 0 even if the GPIO step fails:
the GTE no longer captures it, and hte_ts_put() treats an error as the
line still being held, so it could never be requested again.

Fixes: 09574cca6ad6 ("hte: Add Tegra194 HTE kernel provider")
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte-tegra194.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
index d77588851cba..8d5a803075f9 100644
--- a/drivers/hte/hte-tegra194.c
+++ b/drivers/hte/hte-tegra194.c
@@ -695,22 +695,22 @@ static int tegra_hte_release(struct hte_chip *chip, struct hte_ts_desc *desc,
 	gs = chip->data;
 	attr = &desc->attr;
 
-	if (gs->prov_data->type == HTE_TEGRA_TYPE_GPIO) {
-		ret = gpiod_disable_hw_timestamp_ns(attr->line_data,
-						    gs->line_data[line_id].flags);
-		if (ret)
-			return ret;
+	ret = tegra_hte_en_dis_common(chip, line_id, false);
+	if (ret)
+		return ret;
 
+	/* wait for a handler that accepted a timestamp before the disable */
+	synchronize_irq(gs->hte_irq);
+
+	if (gs->prov_data->type == HTE_TEGRA_TYPE_GPIO) {
+		/* capture has stopped: forget the line even if this fails */
+		gpiod_disable_hw_timestamp_ns(attr->line_data,
+					      gs->line_data[line_id].flags);
 		gs->line_data[line_id].data = NULL;
 		gs->line_data[line_id].flags = 0;
 	}
 
-	ret = tegra_hte_en_dis_common(chip, line_id, false);
-	/* wait for a handler that accepted a timestamp before the disable */
-	if (!ret)
-		synchronize_irq(gs->hte_irq);
-
-	return ret;
+	return 0;
 }
 
 static int tegra_hte_clk_src_info(struct hte_chip *chip,
-- 
2.43.0

