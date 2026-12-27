Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364824;
	b=QorNynWn3lpeGm1q54kj39ehtQ74rYc1XyBR9wAJ4t3Fqz7PmbElNX4hBBCTyJoBqvdL
	 /53DPLgLgvTpVKUOrVrA/9wsJZiB8RBc6yKnD2WQBkcjPvKy4ZvpVTxSMPOR1n8+j8OwP
	 1CJxufmgkBsgqniZXmjg3jd47noM7DEXTO8dm0ee+b8PCrMrnWaPrvbYazYnpkCFdBHAA
	 drLjUHOgLExV5uKyLBupySg+UZF24RgEztu6S9Od/Q/8rf7vjGIt9yLbqeN09QQEH/v7H
	 CHo53krxwSS4/psemtXOqAMFZat61o6DvYC61eDSUt2+47wiO2ElgHIgGnqkeBC1N5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=EHTp9CYboi0g7bMjuKOm9AzU7EjwayuXuJXQ2hQktUQ=;
	b=q5Wj9f9JJEj29DgjdvgL7GZeCmKX+xkP1J/oyhgeFX+CCb2Ual+a1+7ZOP6PdfSXNfMb
	 +C9H0YJbfwluvpzF/RR6B8xjYkz9AHVoQhhEcsjSrD3aKVVXjRGoVHh9V/m7XsrsBMMvX
	 n6gUQd2gzPbVJa4HXkjEMaDROCSY89FUSHX8f033WuVCtFzD92mVQyQnmw2+SYOUzXyNc
	 ae+Z37hG6+EaAtADTq9w5n5mvPaghSmh/7doOULTJDQIbSc6WjEVCiYAHjzssPV46OGza
	 HNKhohEAQVmqVeCaiadS3iARAlMKWrn00b+MzXnRJvrtGxOIf4wlMT1/5cLZ9/2wZVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4eyl8n+;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC54606A31F
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 09:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC54606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4eyl8n+
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55e6cf94434so50913561cf.3
        for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 01:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798364822; x=1798969622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:user-agent:mime-version:date:message-id:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EHTp9CYboi0g7bMjuKOm9AzU7EjwayuXuJXQ2hQktUQ=;
        b=v4eyl8n+r7LbjwHkfMliY9E/5I+tsjSDxR8FAdlAy+9ypxtArG8s9iuwnvhOyoQsPJ
         /G3FmM8qVdPk1zPvPfO/wUvI6FJ8BxKwCQ9Hm8ng6Y7g7/Vz4MhN8A2LINbfRjs+m1yd
         vqHB6sK8Tgb6kLoG02CjGi5HXSfMG/Evj71kvw4xAOJOceNAYL0/ZuaWIFJ/EwgWoRy7
         OF1i0ktZwgCnrQOeXqOamQ85LBsT6BBo1yoAGYkMpwNdNY0j5o5QHS/D8HS73nXxDWnB
         pSwAa28id/huMAkSxzuNnion4cVzPM/BZ16Z0jZBgOlKQhik42ZxpEU+mvNxOIq41Xj3
         w/sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364822; x=1798969622;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:user-agent:mime-version:date:message-id:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EHTp9CYboi0g7bMjuKOm9AzU7EjwayuXuJXQ2hQktUQ=;
        b=j5iol//PPKy9dkla9s5X32n7etdl+H4K/M0+JqS4OOoyU4fRKsG7Q3xkxzS3qHQWZP
         h+jBONdV7Qb7gjOPHM6/T/TV6Pcb/81YPILF3TG5ByeMeV6TttEID472WgXS+ruLnbZu
         cbjO5hI/kooAObc98O1ufo66teI9B3SCHDrXxoHvkPxLjm+Z2gwp7jh2OvlcDt6fR7fm
         fBRpnb+b9vy8AlHsHRIPj4eQ9my8sjxGJEe/YJsz/jz3sMOuahF4/vr9Jecihnf1teXy
         gH6CVmRlDIUZ5m8EQMMUnjyB+Ezgvukgn2trI8gG0mMfMF6C0StEz1xIHvXGdqCgkrvW
         bsPA==
X-Gm-Message-State: AB4q+uH6R3S9YPZmEvejpw90lHebhEJ1S6r3FBwfzMwcPD+7ckZtkXpW
	utdBrDMqqBIuGYXZiOEEzEnyTrtdWhXYU1YOHMDGJ3WKR3hPQYTX1ARy
X-Gm-Gg: AZFdTZcE6GFyeMdCsV4zaZooR3ggl2ONNtXS+DnmaM6nzeV2ixukQOagmP80YtdfX1l
	Tn+zhZXzDbWkoWj6V2jTO8IEqZkVNyFzxpw3wkmtIUUhR5YPEXisi/RtwCGaRU2d5BO6sKtWW3T
	rFLwDI0UViPXs1QsKhzqM+wqGQDSerow7tCNxlWCAeosMnOjwBzbiGylrvzIzjLfZIsIDWKzsfu
	3NM2bq33WfZZOOzeOR9mrcI9eWFMWBzhTAyh9cBFROcGnF2npjWL+emZ8rlLW7aAdw73sw3tOPk
	J6NL9my7V6C+zOhXdbfDLzX46ZRN4jjpfaZF6GsFlHLuBVSMzcurkmiCVeppIagvjeA0hC7Wlex
	1++YTp9CIp0W6MNFcaxEmdysYl1oFZ6v7gfthpv33tzuYU4L2v01AYNbaHq++xoZ/V2Mjbga4nk
	YJTdLmH59Mbc1F4qLkTyaEEHqCU9IOUL4hLSU3Feg03ppF5iEiE0jNhKdrZYcWe34xc55EURyqP
	19KcA/8C8XGRJ7+Xr75ajJzSa5M/aeyRWFhyjlcCkj7Zm4+ur2bAosVIYjT6PiR+3EBIDvL/AEp
	s4RCXKqaUvuPeA+8RRuLnUZaAidpuHSlc3MBpw0gTwwhHY+z3R0QDWRx7P0d3UzUVkZlqykVhSs
	w9TPb+Z+v8OVCvtHW5qQ9brD6Egz0JoMJ5q8z0KwDXEC01Vc2CdkjhQ56cSoluvdmC41+FWcoMV
	n5DcSwT7kSJYlYWq7yV7jyKhQ4cenHhEmDlUDSmhOKJwCr02PqELgE
X-Received: by 2002:ac8:5992:0:b0:560:8147:230c with SMTP id d75a77b69052e-5608f42ee03mr260629351cf.4.1798364822121;
        Sun, 27 Dec 2026 01:47:02 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56088dd424fsm144018441cf.3.2026.12.27.01.47.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 01:47:01 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <43388c5c-6c23-428d-b14d-012fd629c5c6@gmail.com>
Date: Sun, 27 Dec 2026 04:46:29 -0500
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH] rpmsg: qcom_smd: Make the bounce buffer as large as the FIFO
To: Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

A packet that wraps around the end of the rx FIFO is copied into the
bounce buffer as a whole, but that buffer is never larger than 4 KiB. A
wrapped packet of more than 4 KiB is written past its end.

Such packets exist: the modem of the Moto G6 Play (MSM8920) sends them on
its DIAG channel, which has an 8 KiB FIFO.

A packet is only copied once all of it is in the FIFO, so it is always
smaller than the FIFO. Allocate that much.

The bug was found and fixed with the help of Claude, an AI assistant.

Fixes: 53e2822e56c7 ("rpmsg: Introduce Qualcomm SMD backend")
Cc: stable@vger.kernel.org
Signed-off-by: Olivier Pinard <OlivierPinard92@gmail.com>
---
Tested on a Moto G6 Play (MSM8920), on 7.3-rc6 with this change and two
temporary prints. With DIAG streaming, the modem sent a 5106 byte packet
that wrapped in an 8192 byte FIFO, 1010 bytes more than the old buffer
could hold. It was received, and DIAG kept streaming. Wi-Fi, Bluetooth and
the audio and modem channels came up as before. I haven't captured a crash
or a KASAN report from the old code.

qcom_smd.c is the same in 7.3-rc6, mainline and rpmsg-next. On mainline
this is build-tested only (arm64, W=1).

I found two equivalent changes after writing this one. Neither seems to
have been posted here:
- Qualcomm's downstream kernels have "rpmsg: qcom_smd: increase bounce
  buffer size" by Arun Kumar Neelakantam.
- akbar_npj fixed it for OpenWrt on msm8916, after slub_debug showed about
  2 KiB of DIAG data written past the buffer:
  https://github.com/akbar-npj/msm8916-openwrt/commit/cc334b193766

Claude (claude-opus-5-6) found the bug while debugging the modem of this
phone for me. It wrote the change and the message, and ran the build and
the phone test. An earlier version grew the buffer in the interrupt
handler. A review with the Sashiko prompts suggested this simpler one.

 drivers/rpmsg/qcom_smd.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/rpmsg/qcom_smd.c b/drivers/rpmsg/qcom_smd.c
index 7dbe1c6ef..78673fa26 100644
--- a/drivers/rpmsg/qcom_smd.c
+++ b/drivers/rpmsg/qcom_smd.c
@@ -816,14 +816,10 @@ static int qcom_smd_channel_open(struct qcom_smd_channel *channel,
 				 rpmsg_rx_cb_t cb)
 {
 	struct qcom_smd_edge *edge = channel->edge;
-	size_t bb_size;
 	int ret;
 
-	/*
-	 * Packets are maximum 4k, but reduce if the fifo is smaller
-	 */
-	bb_size = min(channel->fifo_size, SZ_4K);
-	channel->bounce_buffer = kmalloc(bb_size, GFP_KERNEL);
+	/* A packet is only copied out once all of it is in the fifo */
+	channel->bounce_buffer = kmalloc(channel->fifo_size, GFP_KERNEL);
 	if (!channel->bounce_buffer)
 		return -ENOMEM;
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0

