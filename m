Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190161;
	b=4XqrQsKUkoEruYVekpKsVnJbpHCHrbTlTlOB1WghB0Fgnwrjsc/UE4OXxTOGxi4TwyZ1
	 e5xpdOmLpGRTdPUntqzw0TDuULJkq4Ow39zm8RPNSHi2k1hDoGbPdwORXNrvhgSWH6h3t
	 wF2Itrgz+xn+eyuTSWX84fblJ/qCHJ2S5gh09bMU0kMdNCKxEWsKgVeqWYO4gFcfHOrUv
	 3ljm9EVtM+BCUCpOEoUn6jCGb7IEGYrLjE7swBASl9+nbKmCfjMShLpNERYKBGbLYQPuU
	 39xpuLKxlGhLxxaAQYaNXlk/E1krAOI5i61XB7OvpP0yox6EngU8yR5riQhQzxUP04w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YyWLdIcm6k+KSxcUcKdIerq5UxCWjgyB4ywjwOHlQ/I=;
	b=aav/SPpwdPwZPcKFN7nf+6Sn8AgrX5xx5lwVQp7WWCPR8Wd8NPYuCWAGH6XrSM5JsI+z
	 UdZTMCPV/r6Tlmb8FcxsrIOjC4WSLRdFmn4jXZTVhUoPkHQH1s4NTeaCImIKXy5orMG1c
	 IrSX076UsLK3ynO57wuJVn0UsdT5XhCMt4HuBoUsfJ+8ckq0T6FwgksP5XLVF1f4ALhc0
	 oEME0C0czEs7Z4HMsKCwiPdP8DZ3IrvlNUJIka1D3b1jeRg/uKvYKdr2RqIRU0oRi6I3p
	 aXoT5ZI2ywGJXO+xDZS+bIIBVrQEeXmeT3dlDlZ4tiG/h6EcFvLGc1nBz37xD3rGhvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWuNsfnS;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D1B606A32F
	for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 19:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58D1B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWuNsfnS
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so22443515e9.2
        for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 11:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190159; x=1797794959; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YyWLdIcm6k+KSxcUcKdIerq5UxCWjgyB4ywjwOHlQ/I=;
        b=rWuNsfnSXqt2HD2rw7eVwQAVizEbptiuyNUPKcwEOzuj/eFGHL30UBWUpmrseU4COk
         kue7G8HslNb+SuOsQdgvQzrb/0pgVVLes/3M8IrS9wc3sSlq97c4D70wRIK+njeMLb3y
         Rj6F5rOxV8I8iaz6BDDaem07lA+V5PTHemg697eXToW0Fy03TWejgHQzZRlIfDnNWiX4
         3uh8L6mtT0jxyJ3MR5bJOp0WpBtekTH19AgOk236lFygdwvENSXoA6n8oCR5kMFBrGEx
         h2+Di65MAMe+WhpCDm3xlkaOpoa4bu8toHt6tHqdfbwz2K02EtGno24pznd4qRIIxH+y
         sF6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190159; x=1797794959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YyWLdIcm6k+KSxcUcKdIerq5UxCWjgyB4ywjwOHlQ/I=;
        b=UBg2AwozJVNAL5b/IhvoiioKiHYM7IIdLFahJUNchL2/bnYbZ6oY4ojpPFTQNnTGs6
         LK/t8gh5KqpvlaT+tZXiKL9YHtJK4SbsadZpctnerkZUSAD+Wi4E2kdhR7wiYJieQjDN
         icmazUqjy6G8s6H9eBe3m+dULmdg5ghvaDMWdvFAG020MvG+YTK5I3V3GnnLaJXYdsJv
         at3DwMVVWeJKpTdV6koAgxWMJECBbFIj/p4obUhcsimaSLntk7/K7Bu9tjXYF+VmjTM2
         o+slUVrrTM66oSaG4KU2Ni87wi45Ugr1VfmuaEcnJsZfwWNX19jKEEs1xAmOp7Ir/MTb
         DndA==
X-Forwarded-Encrypted: i=1; AL+hErHt4kQkhoxhsc9TRfYypd0I/ulfl0ePWIW9tETgMUZqyt3POWLrXIx0VNrOnv1c3lhvhrZC8wGHpSY=@lists.linux.dev
X-Gm-Message-State: APuU4Z+hM880jmxIbqn+dP18DixZ3/47yo8TJNOy/nL3XBWCid6QD+Bn
	lhAxwCMdFcnC9RHG86ebt+ghznVMn7xMcF4YlUR9wTbDZildc316emIc
X-Gm-Gg: AZFdTZfTenEcCB4ubFZxlbJAe4UAFyb2SSM3xnslMctUK/E4nbj3ADfrngPVLZsjmGm
	Onec9vyqCpJdNhzdWtszGr4y0KzOMcRyRBC53JyOiaN7lpfUkGE7Vzw0le2L2TaEavrLsOKFG9w
	wTk2WfHczK/o1KZ/jqDT0pYQ5S9MmXBz33I0PS0XvLFIlPJvTVgkJ5QEyhwPHtqeD0Kd/AhlZj3
	+1J87EY+xJybCxjJfMir5zyXWdRHa+xZahTAorKGNym79qlivyvAYYx0/fRby3r8GbEqmUw3IrS
	WhDcSZWYgD9EwP0nn98RZ4PeNzx32zhTls3k25NI1N3Pwc2UmbdKBikfjAYbirBp3Oj2rls8nko
	HOrLqa9GelglNJf4l39p3jeWRxc070GbUZ0Z5XsjChlrxdZ2ONciIyjJ61pFX+NzpCplRrAziaQ
	ENOAiufDiz8GDvIpiwR0jYEeDvQmgAXpWoMmcuSsYvMXnRW36to4DayU0R23d81ORfn1X3FPTsH
	L0EfYH+EoOdo8VhKBVTzhVFNS1fal3OlQomTceCSpli9EeCYSIrUfx+sUjxzYYjxhh2kyJqzNnV
	hY+AJmdOhv79yLpiZYXli4pxDbTvEVQJHh13Vc/OeUHYNBWUXRpceQyr1SdxyfJD54E5cag0Y0H
	X/DS6
X-Received: by 2002:a05:600c:4e86:b0:4bd:8168:eda2 with SMTP id 5b1f17b1804b1-4bd8168ef91mr23557955e9.12.1797190158686;
        Sun, 13 Dec 2026 11:29:18 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:18 -0800 (PST)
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
Subject: [PATCH 3/6] hte: tegra194: drop timestamps captured before a GPIO line is enabled
Date: Sun, 13 Dec 2026 21:29:07 +0200
Message-ID: <20261213192910.2934104-4-eli.gavril@gmail.com>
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

Enabling or disabling timestamping of a GPIO line can make the GTE
capture a timestamp although the line did not change. The consumer
can see it as an edge, possibly after the line has been requested again.

Drop these timestamps. From the start of a disable until the line is
enabled again, drop all of its timestamps; after an enable, drop those
captured until just after it has taken effect. When a line is released,
also wait for any running GTE interrupt handler to finish, so that it
cannot deliver a timestamp it accepted before the disable.

Fixes: 09574cca6ad6 ("hte: Add Tegra194 HTE kernel provider")
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte-tegra194.c | 30 ++++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
index dea5f9e79005..d77588851cba 100644
--- a/drivers/hte/hte-tegra194.c
+++ b/drivers/hte/hte-tegra194.c
@@ -17,6 +17,7 @@
 #include <linux/uaccess.h>
 #include <linux/gpio/driver.h>
 #include <linux/gpio/consumer.h>
+#include <clocksource/arm_arch_timer.h>
 
 #define HTE_SUSPEND	0
 
@@ -114,6 +115,7 @@ struct tegra_hte_line_mapped {
 struct tegra_hte_line_data {
 	unsigned long flags;
 	void *data;
+	u64 en_tsc;
 };
 
 struct tegra_hte_data {
@@ -609,7 +611,23 @@ static int tegra_hte_en_dis_common(struct hte_chip *chip, u32 line_id, bool en)
 		val = val | (1 << line_bit);
 	else
 		val = val & (~(1 << line_bit));
+	/*
+	 * Writing to the enable register can make the GTE capture a timestamp
+	 * for the line. tegra_hte_read_fifo() drops timestamps <= en_tsc, so
+	 * U64_MAX drops all of them until an enable sets the cutoff below.
+	 */
+	if (gs->line_data)
+		WRITE_ONCE(gs->line_data[line_id].en_tsc, U64_MAX);
 	tegra_hte_writel(gs, reg, val);
+	if (en && gs->line_data) {
+		/*
+		 * Flush the write to the GTE, then take the cutoff from the
+		 * system counter, which the GTE timestamps with.
+		 */
+		tegra_hte_readl(gs, reg);
+		WRITE_ONCE(gs->line_data[line_id].en_tsc,
+			   arch_timer_read_counter());
+	}
 
 	spin_unlock(&gs->sl[slice].s_lock);
 
@@ -687,7 +705,12 @@ static int tegra_hte_release(struct hte_chip *chip, struct hte_ts_desc *desc,
 		gs->line_data[line_id].flags = 0;
 	}
 
-	return tegra_hte_en_dis_common(chip, line_id, false);
+	ret = tegra_hte_en_dis_common(chip, line_id, false);
+	/* wait for a handler that accepted a timestamp before the disable */
+	if (!ret)
+		synchronize_irq(gs->hte_irq);
+
+	return ret;
 }
 
 static int tegra_hte_clk_src_info(struct hte_chip *chip,
@@ -742,10 +765,13 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 		while (acv) {
 			bit_index = __builtin_ctz(acv);
 			line_id = bit_index + (slice << 5);
+			acv &= ~BIT(bit_index);
+			if (gs->line_data &&
+			    tsc <= READ_ONCE(gs->line_data[line_id].en_tsc))
+				continue;
 			el.tsc = tsc << tsc_ns_shift;
 			el.raw_level = tegra_hte_get_level(gs, line_id);
 			hte_push_ts_ns(gs->chip, line_id, &el);
-			acv &= ~BIT(bit_index);
 		}
 		tegra_hte_writel(gs, HTE_TECMD, HTE_TECMD_CMD_POP);
 	}
-- 
2.43.0

