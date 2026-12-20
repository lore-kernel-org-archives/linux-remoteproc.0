Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793089;
	b=bGnwKwj0tkvzrxFM85kP8I6/E2zVluIyawMMzk32UbMedaOs17IpKabWyg3h2/ftJybO
	 pEJUfqZo7iHdAeeKDOicEx5Q9LNUeC01mnTaRn7vUxOjy6foja1zY0EQ0iQJpzgXIBkeT
	 UqzgqCwtjK6jalCtz4Xnqw3xmty4BbiWH27hjhg/cRxjHdbLju+ZVjrhEBtaBeTpKuNrG
	 1WdY1d4WO8L5Rppv0NXZfPouSzkMVC7zu8jjh5H7VQwW2GHXHRbQUJy4plve6q9UElku+
	 ourrln3wBk/RxBkE3p5pmMdOCeyMnwjYEmUi8RU3towHzQBfLUhUgrw/HHe3tGmlg3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793089;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JBgUdSnCNpaNSWkxEwd61bmeYSWif4D0IUFjQeBxNM8=;
	b=xgutacX2rrZNO4KlVUDbrq5wRApvxCgog1q/WK64TPWmdUMyNO/HK6kEfz6HSvia2612
	 EDcIo3jrk/oPHu0cNGgcWfEwNmc0CH+Ql7DhyEv07n4lIg6wMvxtHgWZqrf85mIobRMG5
	 XAa8QD8D2s47gqzZGac5v8G8OT46o/7892nmSmH6v4T08U22fgrx6BDdUhs8fQP3JPPEw
	 ZPGMFjSQoYzyjavVCtkAlhb1foaUfyaGjOEXiTV7OHzj6MxcIajODOh6CGTDBO35lIYyR
	 9e0oJdyGiAP5sWwywWFKPh5Fyip46eI2TYjxy1Cs5nISUwkHayvt2o8bJP4u7rELXIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nl7JEwRo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD56606A31A;
	Sun, 20 Dec 2026 18:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nl7JEwRo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 829F81F000DC;
	Sun, 20 Dec 2026 18:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793089;
	bh=JBgUdSnCNpaNSWkxEwd61bmeYSWif4D0IUFjQeBxNM8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nl7JEwRo1D5rP64kksmmAkvZO+aCUP7vFqFM82wGioNAuDtcdcUT4WVpuzb3ZhjHw
	 UEcImF8i6B1JdXVsL6OHCvp4IlSdm5rxvkUXIQye0HT+4eweAHh/3xOhaafQLzJvef
	 wjcWmNJgoHkohmHCy3Ho2eAcev7WmFBsxMnwEaZ6w7HZ+zSn2d2vTXTe261qwbl9F0
	 t4gstPVIbXpNtILRMcNvnloU5wRxJXdfbM30o7s1wwa2cr7V2H59tSH42we8266Q3Z
	 RFkaJ8C4sD7wBVw8dX9oFlY4Kbp/pkvBdVfLoHNvuiDaX7FjcAv1cNzc0vaiRayKsY
	 mAlAEXcxalMAQ==
Date: Sun, 20 Dec 2026 19:58:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Devon Openheim <devopenm@proton.me>
Cc: Mathieu Poirier <mathieu.poirier@linaro.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-remoteproc@vger.kernel.org, 
	Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: remoteproc: qcom,adsp: Add MSM8937
 ADSP compatible
Message-ID: <20261220-powerful-fast-mayfly-fcc1e3@quoll>
References: <20261218-msm8937-adsp-v3-0-624d4f97261d@proton.me>
 <20261218-msm8937-adsp-v3-1-624d4f97261d@proton.me>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-msm8937-adsp-v3-1-624d4f97261d@proton.me>


On Fri, 18 Dec 2026 09:16:27 +0100, Devon Openheim wrote:
> Add a fallback compatible for MSM8937 ADSP, with
> qcom,msm8937-adsp-pil falling back to qcom,msm8953-adsp-pil.
> The existing CX power-domains and qcom,qmp conditionals already
> match via qcom,msm8953-adsp-pil, so they need no MSM8937 entry.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  .../devicetree/bindings/remoteproc/qcom,adsp.yaml  | 30 ++++++++++++----------
>  1 file changed, 17 insertions(+), 13 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




