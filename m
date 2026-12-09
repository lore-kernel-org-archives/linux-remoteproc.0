Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854068;
	b=HE3o7tZu41Koy7NqafCDk3Whr/bhROCSsSFjfn3lPYIkMAcbI9+M8g+GUoDIVfiSUO75
	 BaA//ujrVaqyJlTOd3C9hfm2I3ndk4pw/Um5zFJVBj4GW7V8dpRbOrrJB+3TiED0m52LG
	 Xs6fkGyZHvLXo2TWPIJirNUwpjc3ozskQCPAYjTTk5k84vQweQSn4BjkkQaUnqJuxbyUE
	 KDxJTDgOa/8rsbp4LmwYaKIJb0x57PPy2xxbmNi6L2xuyIHZuS+z4sYIFwv0mPM6mOAs/
	 5YnvG2dF+AcrqYRJaZe2yI0jnoNnKHCpClLHmJKBbai+zMcGmaOWCFyxWtw7PZwmHTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=8Zf3pUjGFd8M4EZtALw7/LLIzt7WjXk8+H7FLmBFqEw=;
	b=cX8Cg7vyGJvto5Y4FkrJVAeF03htdgO9vwv4bDKKIhRGWB6TeM3Glq9VZ/41k6kmZ1HY
	 Rr/N2XWq/ebqtmFH50b3KU8r+zhETNwLT2OXQgz51p7bcNk0HghXd+AYkyrnj41ajXhbi
	 TQenjtZ8kFfBkAD0qEhyRgPJrs6SdNHeTLzhvAdm2chRTQgQmYYEG+fol6lAk24O2AWez
	 7e1IDppbWZRsd9z2YdVPuV6T+KvfdhPUIbfxiof0lH6vsfu5agchu/Q+qqTT8K22zDBQn
	 WSiQRGCqaibTYXaZOMgNGCG5SjP1wIlckuSyMNnSlOGHJ9C6iewBgNYAI/kAMo5C6+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TldNR6ja;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7F1606A32F
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 22:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A7F1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TldNR6ja
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55725f83eeso181589966b.0
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 14:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854067; x=1797458867; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Zf3pUjGFd8M4EZtALw7/LLIzt7WjXk8+H7FLmBFqEw=;
        b=TldNR6jahq+3UYYHClPUxlbuAzs3R0rrWGRQ4oh+IkgI4eV2XWwWX9ozT99eCf5+2q
         HE9/A3NqqwmWS1iTV4znVAFfWPEBdZ3e4xzApgGOPObTHJPpnbJliCoscSkUy4Ux7jUo
         kWGeuvRyXougrbyL5ReSqxpwl3+z16bg8GBKZ6q3Rw+/FkFQ438oUtNeRFlI2adEysKR
         +mSCrjxuhHgEod38BxT1sgBr0sMjG7smfAXbqZoY9Fvx84fFrfWKDLs7qzHHTRNvh2IC
         IV4QHQYWXhUc1PqZUOiwGooK7Ljhp+0Q5sCU5zVRpWKf61KEaoCjN9wHXahGnENVjvD9
         oLPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854067; x=1797458867;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Zf3pUjGFd8M4EZtALw7/LLIzt7WjXk8+H7FLmBFqEw=;
        b=z9Yce1Yn4ZAGccWpgZY5nNdJc0+ZC1kqnWEcZyx7mb4QOI0npYxL2Z0/Zv9EgqDCJw
         Jgyd372ge+3oIKQfo9A9IHtPufBlsPbKgnGluwZTbfjJ9mFkVKEp/uESnEiI5YVOutVH
         QylpKOVv1FBGYerz2iZkeqQ3DMnkPefAbrZLv73w1+G9BdcoTFVZdOR6bMTmY3+mDBaz
         Z+aJ/5/qhh1IRzWq4QiheWMidxBgSNqrWNxHdi40Kj9MXRTJzKn0LNfOMbpNKplMOP+J
         rfOa+MGVI+Zcx1IBmeWbu1d+wdGxXbxSlaZW0lCHkf2iVJIzWRT/WDpwbFJuDoRWQ0p0
         v3kg==
X-Forwarded-Encrypted: i=1; AL+hErGCUGKJnUW0oY5RAjo8nnBpEGQSDWreKupOrmuRw2jrmK7NPI9PP+qVDHwN3j3bRk/3UYBn/IlZelelC/cOHNlA@vger.kernel.org
X-Gm-Message-State: APuU4Z+0F6fm62IDANIHGRqTvq4l/stl2tNd6yoAxlapkKO4Oyu0Rq2P
	3NK9MtVsht1ZEkTSmSGKgE2KO+SWNefPUn0EggAremxj8Mc2qHXnFjlm
X-Gm-Gg: AZFdTZfCHf9DSbnw380SkoJZLOFYWB5VKbL6/bNL5joTe7W9cwuNZeADTyTAX+FAAAB
	uvi8tl4Y6ud4OXK5KuuIiB2/RpaAf9hBhN55TIwKt787ZqGTAtNeaAuRawIwotoJ5LTjZnY1+cK
	iHEa4yNuTaC2Whnsyci0eDbejpy+W2GF+0XvwX68wtyopR+kLO6RJFq3QA9h9xRAl5E5tC/KiNu
	/WUWuNbHKrCr+fGJ/agD4SlMiYXR1A8dC8kfz0747iXA0UmzyIAT5AiZBFMwmwoPDXmq6IIFik/
	DsWRz8qvcqx2aCUSmyntb1ynQRqHZHqzG9ubS+x91IxhC+sR33UCPOyy5N8B5FMI0aXJHTD5rQg
	oo9xJdE1ubK2pTnCmYWTRLcitSql7DFYkAtmbZh6hsjW6nPHo51gMYj6AOP7MJT15oqvv7S9XTj
	Ru3cYeoF8H2EbGFf0Z13+S/4A3IZMAFopZOVgfWt9iP0GdCE4OlTvzZ/yTBA1MoWGMB1BqsTU0x
	JioNu9WT8ASE8AU3SoyYq/LAeeGZy511qGBQsE1CykCQaalQNAJ6u/Pxsi4h07Yw31US/iYWM9L
	occnM+9iSCyYK7nx7kAqumSAMkiZm0ZjmpY+bXekUXHb
X-Received: by 2002:a17:906:5415:b0:c46:8063:220c with SMTP id a640c23a62f3a-c5596065f01mr242216566b.11.1796854067027;
        Wed, 09 Dec 2026 14:07:47 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:46 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:38 +0200
Subject: [PATCH v3 3/7] soc: qcom: pd-mapper: Add CDSP domain to SC7180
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-3-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org, 
 Vitalii Skorkin <nikroksm@mail.ru>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroksm@mail.ru>

Add CDSP protection domain for SC7180.

Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 4294a38ae201..7abf830423dc 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -486,6 +486,7 @@ static const struct qcom_pdm_domain_data *sc7180_domains[] = {
 	&adsp_audio_pd,
 	&adsp_root_pd_pdr,
 	&adsp_sensor_pd,
+	&cdsp_root_pd,
 	&mpss_root_pd_gps_pdr,
 	&mpss_wlan_pd,
 	NULL,

-- 
2.56.1

