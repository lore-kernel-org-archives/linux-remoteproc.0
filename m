Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650319;
	b=QT4STT9eISwD2koyI3s+aRajZDLYIleXNVo0CbV3SvlMoQsA7TuyEZzvNQzUAj8NcIOq
	 y6XA8Fhvpcsydxr+b7ZhftzoDxCpxURBoAfQQS+e9JMwJDFbrkybrhbiE6/KylTVQkgf0
	 lq1HCghssKlOFORxs9em+NlgwCU+ey1H6+hrzgNTsWlZ0Q8wGDNGunjXZo39vDYLOHavt
	 i7/16DPZK9hX93NqN8bKGdsvd1d63H8EyxUcVKfVplcI3iVA3rs+5VWaVv0zOe3jfWNBI
	 Q4UPsvu+qcyjlW6S/8wB6ySooNAs9W2WsI0OcyvG2SYkJcjrPDzCHIawzJpp30unOdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=XOhn+PDOTPTY29xGsPongznHFIaH4YtkwGLWdQjGWvM=;
	b=vn6rGFwjO6noPu379rODDaaGFhOstao/x1wUAw8H4RgU452aBF/M1ssJeLKZGxMhvXhO
	 G6SF7/Rvt9J0vQyQeoCPF4ucrxAKtFoHuutVTzzp/iIBtcGIFGnTfv7FaPFC7APxz8K7V
	 dBjvRLKMXBeViOwTo6DD+z/gGtWCSygwLf4eCcjmQDO1iSuTwgnM9RpmoMqurBOFo1EV0
	 eb7DTFMkGHNBhWXRFQcD9V2jIhmJXtVhFEbIx+xH8E1zv0jRMuXqNCjLhlr+7NhmGhe+9
	 dD1iRv38Mo6EjhR5jg1BuuarcmAUNZ+H0P+2NKVdAed20NaogVsFz+ceCOVGGDSAi/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X4iTwNsQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA79E606A31D
	for <linux-remoteproc@vger.kernel.org>; Mon,  7 Dec 2026 13:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA79E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X4iTwNsQ
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b32daac9d7so21653317b3.0
        for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 05:31:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650318; cv=none;
        d=google.com; s=arc-20260327;
        b=HAngCwlYneaAzCZgGAk0hRA2YGAKka79OLKe+7B5mwmgozozfCQaXIa/wjrco0CAKW
         2xEZxn8CbfXoiHywXbW8ErVg9lsfSbYwkdChWTXNdt1XjA9azzy2ZKD7h+E276fjuhIe
         Ojv+yqD+Of43J36T8QxPDit3nHeWp4nF+99XekJNiqLOv8AtgL/SJTvVMNdZOXCxCDNM
         cBKHylOwlG7160pmdLwFHs8/3UKaYKFJ0NReZYIl5MeZYtttPIS0qbMqH8f6oVMV/3ol
         zHXZz8pIzltw8qO3ir8/9TzJP5d3KYeVxOQVY0jAzhVYM3sD73j49qf21MbJRk/d3Qxr
         3YgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XOhn+PDOTPTY29xGsPongznHFIaH4YtkwGLWdQjGWvM=;
        fh=bON0WUfa9cWaxcteCCRlL+Wu/68tH7r4eR0F1laQMSI=;
        b=o4Ntah5k4s26y0WvuF/6lMT7WzkAGq6yMrNBOAvu0MalY/fuTA1EI9Yh+6hXRZOSAN
         FRHg8KR9FI50QMfm0t9vK8iQbwu2nXJK9xmH/BoQimnuMIigWNNAWblz7VnZvkL8Otj5
         GTN1DtKeRi52HdRa6vmkNi8eANKVHjKaDQAFIr81XjOMxTXouzgoMbKCxiWzR36gk8yI
         rF4ZHN1+k5mglnBqWsauOBVLL1tjn88cEZXVGMxSYkYHkJVBH91vdV/z8urMeo1w4EvY
         Mj5n2PZrH2ZQKeMRNAMUR8520BTZAvP1s3Y0Pe2YKLqumuZ+MXAPBtJ3xP+t52k+aAB5
         qC/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796650318; x=1797255118; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XOhn+PDOTPTY29xGsPongznHFIaH4YtkwGLWdQjGWvM=;
        b=X4iTwNsQMVnu5jIQl1jy+09pndZF6X2AMIBt2qtoxEn+OQ+n1iOeV5XbwxAHjFGPo+
         KGPcfNG2J66VNYNvijcun4LwU8oG2qT8brNr05JDsg6e1kxYSgmx847k4q5DTIFhg+be
         05HawnLONTT2dE8gn8hnxkgw9nmetK6Ed1kSEiSF1vCOjXr7XX9LYo2c1QApTi7HNUQw
         bReTDqcDUX3w3XUWmHvUgDei9JM4eaPvdIR49nBiSW8iAtvvexgfTA3PImh4trIRcg89
         FZvwkTyzWA9vTuFZGJ/xSxDFjtq4r5Z9JddAjk7B5RFNfc7S3edh3pinVALwVhNj4p5j
         AddQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650318; x=1797255118;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XOhn+PDOTPTY29xGsPongznHFIaH4YtkwGLWdQjGWvM=;
        b=V4rPS9Rc5rfuLB3TUBGvOuXu6Ija8IX5xS6mffYPTTxZMw0BWtzKLf8BIzZyZOLo2r
         f8Sn25GwnVXxg87meWAL4vkauQSqco5BfJGAGVAS1cFiEgvDhoP5wBBdeKfc5ojLPhcG
         QFPuCJU0LYnt4dW81avQoW9xymVTTDJFmdVC8skQsElAhna7kAA+5CXd87HL8qJKtZj7
         tYPr8VG25FgGIWGyJI5lZG0ZzdVsA77OdSqdyxK5J48fbvnnhtVXlxZO0knyjS+7/ogZ
         lPA4wxdsYqdlcE7N9ADH3d2g05GTzT3zT8A1GHFCbbeFm0I5tT+b6Gbuja35w8R/T22q
         2YgA==
X-Gm-Message-State: AB4q+uGgxq16cVet56zve+X/pxUCP8Quso5gAZnZG1d0XvvsXYZ6ALnG
	qiC+kWnmUx5H2w8r49Btd8jiV7z1IkvPhOUysXGB/fFKPOMe6abE5aU2ZPtEnAPtxlQN+w8Kla+
	YXsvZjzHaMU/twI2YBi6yqePLB20shg4W35SfumjfWyAwwZyWWRJ10cU=
X-Gm-Gg: AZFdTZfK7IcNboKTkBpqDEcn4tuEkem4+Tv2tOGtrNg99Zluj3jRBSzhARgdJ0oI5au
	R8s17Pp/3EU9lNIdCdWLPsDsJbfPLuoZMXTUt5+C+TTc553KFE2DocrdT9yPmPiTGbuFh6M6c5H
	nU3lADq3JDPSLrfo3OUYcQ3I2gtuZlJZPQD2UTfisIZXB5AE767Rc+1GyadDN+gihwKkg/aPiO9
	t/9fyDdr0jFrDouG2JuJ8qrCdU+GX/zRF8rbpaOMPlWlIw1AZInmaRq2EVvmKGoP/kh8fDc/t8V
	qRtQ7uzubw0tfUgj1+dFA53Mp4Yv0K9754GhrUWdT2u0JdZ32c5O7+e04ys916s3g3+q67orWNC
	Epof2USmogS9ErxYrnwPK/EzWAt1oWbODP8/Rqb+RmvEYTCkSqYbWDIGd1yXDGVBaISW9P/q8h4
	Ju+YrUtq6zLGGsyAezKA==
X-Received: by 2002:a05:690c:7107:b0:8b7:20d8:986b with SMTP id
 00721157ae682-8b720d8a1d2mr1956107b3.37.1796650317556; Mon, 07 Dec 2026
 05:31:57 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mathieu Poirier <mathieu.poirier@linaro.org>
Date: Mon, 7 Dec 2026 07:31:45 -0600
X-Gm-Features: Aa3M54rqhVwwuIR5HhKZUmdNIG8oUNASEDUWknuvdoFzmQAmkY9b7rBfIeg72Yk
Message-ID: <CANLsYkw96gxXHF51WnFv-Q+-HaugATxJrVSOYu8dqqjzB2C8LA@mail.gmail.com>
Subject: [UPDATE] Patch review update for December 7th 2026
To: linux-remoteproc <linux-remoteproc@vger.kernel.org>
Cc: Mathieu Poirier <mathieu.poirier@linaro.org>
Content-Type: text/plain; charset="UTF-8"

For review:
[PATCH v2] rpmsg: char: Drop messages that arrive while the device is
closed (waiting on feedback from author)
[PATCH v3 0/1] remoteproc: k3: Merge ti_sci_dev and ti_sci_proc
(waiting on TI for review)
[PATCH v3 0/2] remoteproc: k3: Recover a crashed remote core
[PATCH v23 0/6] Introduction of a remoteproc tee to load signed firmware
[PATCH v4 0/4] Add AMD PL Mailbox and RPMsg support for the AMD BRAM remoteproc
[RFC PATCH v1 0/6] ASPEED AST2600 SSP remoteproc bring-up on B650D4U
[RFC PATCH] remoteproc: core: add KUnit tests for rproc_check_carveout_da()

Backlog (AI generated patches):
[PATCH] remoteproc: imx_dsp_rproc: drain the vq work before freeing the mailbox
[PATCH v2 0/4] remoteproc: core: Fix the error unwind paths
[PATCH] remoteproc: k3-r5: Fix integer overflow in SRAM address translation
