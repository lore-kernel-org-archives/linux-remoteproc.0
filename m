Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952262;
	b=QVoZRIN624eTz57/5khMjIckVIKMkqPDekx9tpelRUllsNihdmpgedArn2HIG4s7Bcm6
	 Ll2RA4JRvyQkeeMXYNuylK0kgmJ4+vO7uCQNWDmyPLgTGf9Uoux9pvxhzEwzBNJnF8A14
	 YxCCiGUzURlbLw8aWG/vR9RCrZAyXryPQ/VUcuP5tfQ+4IwrL38jLTX1BhrSay3pP7wVI
	 h9HkLJIs6S6amIfDzYhmELYzmX6fwbUfxZ3GB2quxJwQuS+DXl0KvjJT0Bsv4i6qAOYri
	 9EE3EfJqodWq89SFfxSrzUJhiEvJ268OCAStKn/XT/85sXdAM45eLZ39+t/gW5EIMrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
	b=49jjP3V0mFtIajjO2uL7XvzFRuVqd3+YcebSFSLHqMUclMhaEzRp7qHuZb5aQ0hZUAWQ
	 y894+hZImnsBkrOgtjw1VmEEetG5y/9RLrOMRgPU51fk0xqayj6lV9xgzeIsecEZfLjMY
	 L80s3Gn8EDek9NKn1dVuIRB4dd97TkHfBUPIAjXktcRlYQO+tRS7Ap2+IKq70HbULiIST
	 pqFqXUJF1u1MjxeLGcLVEOxAkhOBozfi74/va8ohqbXTkYtc+p3Wrdq2taMqRdrE0F9O9
	 mqP9t3G/cltPXQ30XNvvoE1R8sNzfHoX4n0te+h3qvtolPHA1iplRe7fWf1//AbOh5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oFeDmLI8;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987C7606A6B5
	for <linux-remoteproc@vger.kernel.org>; Sun, 29 Nov 2026 11:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 987C7606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oFeDmLI8
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so6393112f8f.3
        for <linux-remoteproc@vger.kernel.org>; Sun, 29 Nov 2026 03:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952256; x=1796557056; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
        b=oFeDmLI8mznGXOQH/gGfc8VVEZhuo0GTsiYBcU0ONxSw+dqmJm4+7LarCaQvE4frnj
         ZFunqRY+n2Dcd0JruWzxtRfLt43EBHcRGt5eBddkcchDFghNbqXHIhUqq16GdXjvlJuN
         elRYtTQwii2HbUhrHp8/WBuEhlMQ+CObJjotFoY5JjRq3fqj479rt3AmZ6fbNeDzlgqQ
         1oEcyjW15fX7HTrKWOlf4ivC5AjbAg6wXOtBJqdI1gaYXlW/Oir3N59LoStf1wOvqC1x
         qTP+4PrPD3nq5nHikqrgh+PXxMm7h0gohneL5nKFubSiyJ8W9L92a4pZKp2nFxLR2RjI
         pD7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952256; x=1796557056;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
        b=2nqJ8ZBRkYjgxEy4PCqP2FAZon/7uITz6zhUu+pF96t+57uMcBWx7JHF7gx6D7r+9i
         upXorW2QGDQVEpV0T+tA+68olwWVhNnw2i9i0wkX54Q1oqkkLPmQubD/4O5f9e8h7lwl
         mChsBhHC4f169YWYrh/C/sgVhKeD3p9bW259zwZ4YIlynJ6wt+2J10f0+OV2D3DaXQ3r
         bbAMr1gx0yDJn802yScERd5ddw/ehceBwL8qqTeXESZ04Gia1SgWk+psgTkZCayyKnfh
         08XqBlcCB7pKdVxu2lkIsuWh7v2uGq8e/6ikV7XwdYl2xBVV+Ytd32LZmS5+s4dnfRV3
         PiRQ==
X-Forwarded-Encrypted: i=1; AL+hErEjFhXJSxcwa3RWXKhBtzvmWjyURPwakwt5buHy18bzK3fPQwOM0dCzgO/C5yObYUkpRrJNPHKN4UPrZnqEli9n@vger.kernel.org
X-Gm-Message-State: APuU4Z84igaNVaOWzbKtP4AckctsZp6IVENa7q4lxnr3lDLeOy8Sudqq
	UrY7yxDBUS11sM1xfAeGU7x0SccNtJawTqtVwKLPJfNSPVj8xhv7SfjtRBMRjt5rTcg=
X-Gm-Gg: AZFdTZexcVA8a3pGwBVqnDfrditpmi/EIChUrWFkI3kmlf8sVUz3dlsh+StqZ4wUwqk
	dWxyPgWe7UPg6IeYZRo4Z5JJU8hqk3oti/hstd2lm9YrumgPqFMkD60zCrrZr854NpLksiNwfD9
	JVyik0uHuFSLmqVnXhFJKRNrHZH1hWDcGuLTx2IhEtCJBbl9xmjRRIXUlsZvTN9NBwa+Dv8gdSO
	d/wLyt+T4AKlbGI2ll0LeHUq+hjVfcXWyOzo2m6CknFgnU/XG/0uAKXe75n/lrM+mKOkp4sppp2
	E3TZr7LjyZBwQbmUpVyQLT1npKhCc/q2ysuDrgOutas25Le8D06b5wc+NuaBM2pQon7jgcXDXZ+
	ssNxT2UxoOkkxbtcIG/gjhpPnW3xoZeP3a1aK6yDYcjiT9Xp6A4Gt1xV2DWSjPqt4SNtsggrDVI
	X88mAWMHAzD35Q4keq1J1I3uIyghnAK3jDMoQJ7/EpLXDMzJ3/VhxCiSoFwIRj04Q/OuDx3B2TF
	PKeQkWKH9wSttHravkijelCcPonSdTccBWjgAkdrfsAmUhsYAkACcEdkUJrhu5IjyW/M6sniTJv
	S6ghoJAsWycrmRj63kiH9DbyVLmw3e3RcfWUynu9MisozPwjNRRMAvYpN/BAbQlXgFN7S52WB+M
	37LLHXmV+tcHtHwtU/42uNjQmhNo4yG6elNrvXyNwrY7Skwe38w==
X-Received: by 2002:a05:6000:41d3:b0:48e:d36:77 with SMTP id ffacd0b85a97d-4abaa97737emr58068157f8f.4.1795952256014;
        Sun, 29 Nov 2026 03:37:36 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:34 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:47 +0100
Subject: [PATCH v4 14/14] arm64: dts: ti: k3-j722s: Add second submailbox
 to the C7x cores
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-thames-v4-14-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2

For firmware that uses something other than RPMsg for communication with
the Linux kernel.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
---
 arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi b/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
index a59c3648d805..611220ff2655 100644
--- a/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
@@ -86,6 +86,11 @@ mbox_c7x_0: mbox-c7x-0 {
 		ti,mbox-rx = <0 0 0>;
 		ti,mbox-tx = <1 0 0>;
 	};
+
+	mbox_c7x_0_client: mbox-c7x-0-client {
+		ti,mbox-rx = <3 0 0>;
+		ti,mbox-tx = <2 0 0>;
+	};
 };
 
 &mailbox0_cluster3 {
@@ -100,6 +105,11 @@ mbox_c7x_1: mbox-c7x-1 {
 		ti,mbox-rx = <2 0 0>;
 		ti,mbox-tx = <3 0 0>;
 	};
+
+	mbox_c7x_1_client: mbox-c7x-1-client {
+		ti,mbox-rx = <5 0 0>;
+		ti,mbox-tx = <4 0 0>;
+	};
 };
 
 /* Timers are used by Remoteproc firmware */
@@ -152,14 +162,16 @@ &main_r5fss0_core0 {
 };
 
 &c7x_0 {
-	mboxes = <&mailbox0_cluster2 &mbox_c7x_0>;
+	mboxes = <&mailbox0_cluster2 &mbox_c7x_0>,
+		 <&mailbox0_cluster2 &mbox_c7x_0_client>;
 	memory-region = <&c7x_0_dma_memory_region>,
 			<&c7x_0_memory_region>;
 	status = "okay";
 };
 
 &c7x_1 {
-	mboxes = <&mailbox0_cluster3 &mbox_c7x_1>;
+	mboxes = <&mailbox0_cluster3 &mbox_c7x_1>,
+		 <&mailbox0_cluster3 &mbox_c7x_1_client>;
 	memory-region = <&c7x_1_dma_memory_region>,
 			<&c7x_1_memory_region>;
 	status = "okay";

-- 
2.54.0

