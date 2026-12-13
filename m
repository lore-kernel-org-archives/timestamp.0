Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190162;
	b=xPtjM6MS0Qh22z5MyA0O6JF3BYjPgPtZvLd1+IJXgK+uBFm7FQJYk2Kv5sEOKliDxz7F
	 B95cZYabG9HB12vWOnVMmsgmjuEjqRnguxiHYJ2XAldvEliDLT5Xv1ccsaa5fCzo6n/0W
	 VwsKnR+tftL7ULs4yarWSywaQEMYG0s7X4GDxZ6/sk9UFw+3S/B/lZTpI01eg+m32lUw4
	 jNWTaInA8aRD3juwJvot+M+wl2F9yBsKCB8xq5+MtY3tvMAsPKYSzP4yufRQsocYjAzbL
	 TJBXTRPbrxj6KjriMdvc+ORHtoxPs+ioCmAdOja4DGzTcgZDDvgUS+vNyOjyIIDbXcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ixodGB5KRJa3C+NQmc7+u0YZeraAOObYlNXMiJcemk8=;
	b=eALopyxxS9IiTa2Y3VRuCrLAlV7QRdJPlFwjNdGObC/F9H3rhckfH6/6nOP/oQ79G9od
	 EW+UnVQSGLWb5t+7kr8h2wQAmjcpKM7hLWq89sfei5C8LpkaKB3n3xfF4zhTN1rCanhvf
	 QK3Q99AhhNpcKMzeestEw5lhg4JRrIObws6Sv8TCK/bCvrWTOg5hRTuvhZcjoJoxC8TsA
	 HK8F37Sre1z2k8WoGDvRACi1CY1gZUuT8UGSqpMgZpManikwc3T+McX5OOOkKGT19sCky
	 nesdXEq3WG1zv6r3rF5VAwcqTLj8WuJ9Pqej3vs1HwibvzxnqvbCt4t6kK22vbCwzqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=is96uzwf;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143A8606A32D
	for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 19:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 143A8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=is96uzwf
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1810339f8f.3
        for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 11:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190160; x=1797794960; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ixodGB5KRJa3C+NQmc7+u0YZeraAOObYlNXMiJcemk8=;
        b=is96uzwft2j89YjT9ruwbae/sG4TGcuW24/R9jZBL7AE0nJ+qztSUNcbhYGgQXsnlR
         E7Qeb/8QqBETWmBA4ufSPLLf3IBl3x+ZFhFhufloeD2KPEh42O1BgNOd0oQ4CLLGuoo2
         VDsasVUepvKySCXraDd+tEu0tw/SH5rKh23eyN8UXBqZpO6AVuiZkE0RLSzXxhQg9QME
         CpsSTPG1V4XWc6+I0demOaiiwhx87LFEupdTxVQEW1UUGcB2ntq26/oVl1vjB+5ROniz
         /gAGd8pXl0fp/JR5lgkB1in4E1MAzi/petuXXAvR80wPqcZ2vN8hLapUBRKLjA7DaZno
         1PCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190160; x=1797794960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ixodGB5KRJa3C+NQmc7+u0YZeraAOObYlNXMiJcemk8=;
        b=mTy7/zJy+KcREn+XKPlP+qyXQzlhCJo6eiuTXfWrCA+D2l5mZfaF/akEusmfd4GLA5
         c6K4R9SJB5rXxkTe5fysipIQ4xq0MGL/3KznzyJRTyvr7TkmWDaXuBQaJpXIL84InlcJ
         pwF8Gf/U+6QjSRl/t4FveDzw4TGbcwmdhQ5B4O5pJiyXEYrQWcT+IAVVXarbKntx1wfK
         GDIKbwCFZ93IsMt7capO56m8n0N+jgmt7rj0OrRt/UtPa01Xm2Gj33XspNWy224hU4l1
         jYr+B+o/DU/6nkyAk/PE/TUaAko/P/I+WJc6/gjXD9K9eWMP0UYgWnxBx+abCbqbRcbd
         7WVA==
X-Forwarded-Encrypted: i=1; AL+hErFCoKwoQFqncDr05cCL81DM+NvEjSgyo5MXQcKCR/TcNLniej73E/InVGvXAr/1Nizj8QPnJtCg6pQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uFFeNswUG6Nf+K4tcJrlrsIRWqaukDI1N7G+ku7wCbfv4+GeNtW
	zOfGrPBCIXMCCL/+w3qlVKHEaL5wXA6cYHab6nP/rbiQBEdn72NgvihT
X-Gm-Gg: AZFdTZcL64Hyyh5hfFRWRHGIGz+op8jWttKC93S6ZVPab9RRb/jjU/Fy/pIe+tLVRyh
	nbFh5u4tTROZWpN1ZXKvepjUA+IJpwA3GnfkbpWL2D77Ltz3amkK90rXsxBoVU7FR5SKxcc2fb6
	A71tOYfU2TpHAOZX7uy2Tj9kPPgB85B3gt3cBQZGkH/R8IE9PL3Z9uQ4amJzF9leZbFMoy0YgDX
	W8YOoIkpswTsBwa9mYGEwgQU7xAl9FkR43B/8vcWbnJArAToXh29P00S//EzW0WnWjaorythTBK
	eArkOc1b/1Ucul15sTvI5hTanU+7qxRiPoZ2jm4BLIwHVVJFqSEq4+sqm+shYxYAdUjVvvM0jaF
	dxo/vfX4tvfTJo+6LNBEKGmT5UDwhMjwgZk2I1BesWjLFhLsFa8bTXQ3E4fIdq0rTvuxcIJcJjL
	SC9bJM3bVOAhn+41ZYVjbM0tWpSguLV+bS9iHCcR9m2V3p3SeZxdlkZZnoj7/R+/SdnvqjoQox5
	l86nRycgw8VFAIS/PQSIWTX9IdY29KWPhqx7pm8zevAeKH9g9VmhypU6KFOgjL3jBX/1oE6gpeO
	e9E+tHrLUMbFbd8JSfhtKwqezOMi5TllxnfFsamaPyW0mrloBg0tR25NQzJDqrGDj4O0V9HJ27O
	5lRF/
X-Received: by 2002:a05:6000:4513:b0:4a6:a5f0:be41 with SMTP id ffacd0b85a97d-4e55af82ff9mr3807667f8f.54.1797190160404;
        Sun, 13 Dec 2026 11:29:20 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:20 -0800 (PST)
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
Subject: [PATCH 4/6] gpiolib: cdev: keep HTE edge event seqnos across reconfiguration
Date: Sun, 13 Dec 2026 21:29:08 +0200
Message-ID: <20261213192910.2934104-5-eli.gavril@gmail.com>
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

Reconfiguring the edge detection of a line that uses HTE timestamps
silently drops events: if the line's seqno is N, up to N - 1 events
are lost and seqno N can be repeated.

HTE numbers the timestamps of each request from 1, and process_hw_ts()
drops events numbered below the line's seqno. Reconfiguring the edge
detection requests HTE again, which restarts the numbering at 1.

Continue the numbering from the line's seqno instead.

On Tegra this also delivers the spurious timestamps that "hte: stop
delivering timestamps before releasing a line" and "hte: tegra194: drop
timestamps captured before a GPIO line is enabled" remove, so those
patches must be applied first.

Fixes: 2068339a6c35 ("gpiolib: cdev: Add hardware timestamp clock type")
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/gpio/gpiolib-cdev.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpiolib-cdev.c b/drivers/gpio/gpiolib-cdev.c
index efaa6244241d..74be03cc3f01 100644
--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -416,6 +416,7 @@ static int linehandle_create(struct gpio_device *gdev, void __user *ip)
  * @raw_level: the line level at the time of event
  * @total_discard_seq: the running counter of the discarded events
  * @last_seqno: the last sequence number before debounce period expires
+ * @hte_seqno_base: @line_seqno when HTE was last requested for the line
  */
 struct line {
 	struct gpio_desc *desc;
@@ -481,6 +482,11 @@ struct line {
 	 * last sequence number before debounce period expires.
 	 */
 	u32 last_seqno;
+	/*
+	 * HTE numbers the timestamps of each request from 1; adding their
+	 * numbers to this keeps line_seqno increasing across reconfigurations.
+	 */
+	u32 hte_seqno_base;
 #endif /* CONFIG_HTE */
 };
 
@@ -675,26 +681,28 @@ static enum hte_return process_hw_ts(struct hte_ts_data *ts, void *p)
 	struct line *line;
 	struct linereq *lr;
 	int diff_seqno = 0;
+	u64 seqno;
 
 	if (!ts || !p)
 		return HTE_CB_HANDLED;
 
 	line = p;
+	seqno = line->hte_seqno_base + ts->seq;
 	line->timestamp_ns = ts->tsc;
 	line->raw_level = ts->raw_level;
 	lr = line->req;
 
 	if (READ_ONCE(line->sw_debounced)) {
 		line->total_discard_seq++;
-		line->last_seqno = ts->seq;
+		line->last_seqno = seqno;
 		mod_delayed_work(system_percpu_wq, &line->work,
 		  usecs_to_jiffies(READ_ONCE(line->desc->debounce_period_us)));
 	} else {
-		if (unlikely(ts->seq < line->line_seqno))
+		if (unlikely(seqno < line->line_seqno))
 			return HTE_CB_HANDLED;
 
-		diff_seqno = ts->seq - line->line_seqno;
-		line->line_seqno = ts->seq;
+		diff_seqno = seqno - line->line_seqno;
+		line->line_seqno = seqno;
 		if (lr->num_lines != 1)
 			line->req_seqno = atomic_add_return(diff_seqno,
 							    &lr->seqno);
@@ -721,6 +729,7 @@ static int hte_edge_setup(struct line *line, u64 eflags)
 				 HTE_FALLING_EDGE_TS;
 
 	line->total_discard_seq = 0;
+	line->hte_seqno_base = line->line_seqno;
 
 	hte_init_line_attr(hdesc, desc_to_gpio(line->desc), flags, NULL,
 			   line->desc);
-- 
2.43.0

